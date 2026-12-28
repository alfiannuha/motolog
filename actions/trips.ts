'use server'

import { revalidatePath } from 'next/cache'
import { z } from 'zod'

import { createServerClient } from '@/lib/supabase/server'
import {
  calculateTripStats,
  filterGpsTrack,
  privacyTrimRoute,
} from '@/lib/trip'
import type { SaveTripInput, TripPoint } from '@/lib/trip'
import type { ActionResult, Trip, TripWithVehicle } from '@/types'

const UUID_RE =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

const pointSchema = z.object({
  lat: z.number().finite().min(-90).max(90),
  lng: z.number().finite().min(-180).max(180),
  accuracy: z.number().finite().nonnegative().nullable().optional(),
  speed: z.number().finite().nonnegative().nullable().optional(),
  timestamp: z.number().finite(),
})

const saveTripSchema = z.object({
  vehicleId: z.string().regex(UUID_RE, 'Kendaraan tidak valid'),
  startedAt: z
    .string()
    .refine((value) => !Number.isNaN(Date.parse(value)), 'Waktu mulai tidak valid'),
  endedAt: z
    .string()
    .refine((value) => !Number.isNaN(Date.parse(value)), 'Waktu selesai tidak valid'),
  points: z.array(pointSchema).min(1).max(50_000),
})

type TripRowWithVehicle = Trip & {
  vehicles:
    | Pick<NonNullable<TripWithVehicle['vehicle']>, 'id' | 'name' | 'license_plate' | 'vehicle_type'>
    | null
}

function withVehicle(row: TripRowWithVehicle): TripWithVehicle {
  const { vehicles, ...trip } = row
  return {
    ...trip,
    route_points: (trip.route_points ?? []) as TripPoint[],
    vehicle: vehicles,
  }
}

function isMissingTripTable(error: { code?: string; message?: string }): boolean {
  return (
    error.code === 'PGRST205' ||
    error.code === '42P01' ||
    Boolean(error.message?.includes("Could not find the table 'public.trips'")) ||
    Boolean(error.message?.includes('relation "public.trips" does not exist'))
  )
}

export async function getTripsState(): Promise<{
  trips: TripWithVehicle[]
  ready: boolean
}> {
  const supabase = await createServerClient()
  const { data, error } = await supabase
    .from('trips')
    .select('*, vehicles(id, name, license_plate, vehicle_type)')
    .order('started_at', { ascending: false })

  if (error) {
    if (isMissingTripTable(error)) return { trips: [], ready: false }
    throw new Error(error.message)
  }
  return {
    trips: (data ?? []).map((row) => withVehicle(row as TripRowWithVehicle)),
    ready: true,
  }
}

export async function getTrip(tripId: string): Promise<TripWithVehicle | null> {
  if (!UUID_RE.test(tripId)) return null

  const supabase = await createServerClient()
  const { data, error } = await supabase
    .from('trips')
    .select('*, vehicles(id, name, license_plate, vehicle_type)')
    .eq('id', tripId)
    .maybeSingle()

  if (error) {
    if (isMissingTripTable(error)) return null
    throw new Error(error.message)
  }
  if (!data) return null
  return withVehicle(data as TripRowWithVehicle)
}

export async function saveTrip(
  input: SaveTripInput,
): Promise<ActionResult<Trip>> {
  const parsed = saveTripSchema.safeParse(input)
  if (!parsed.success) {
    return { ok: false, error: parsed.error.issues[0].message }
  }

  const startedAtMs = Date.parse(parsed.data.startedAt)
  const endedAtMs = Date.parse(parsed.data.endedAt)
  if (endedAtMs < startedAtMs) {
    return { ok: false, error: 'Waktu selesai tidak boleh sebelum waktu mulai' }
  }

  const track = filterGpsTrack(parsed.data.points)
  const stats = calculateTripStats(track, startedAtMs, endedAtMs)
  if (track.points.length < 2 || stats.distanceM <= 0) {
    return {
      ok: false,
      error:
        'Belum ada titik GPS yang valid. Pastikan izin lokasi aktif dan sinyal GPS baik.',
    }
  }

  const supabase = await createServerClient()
  const { data: vehicle, error: vehicleError } = await supabase
    .from('vehicles')
    .select('current_odometer, estimated_odometer')
    .eq('id', parsed.data.vehicleId)
    .maybeSingle()

  if (vehicleError) return { ok: false, error: vehicleError.message }
  if (!vehicle) return { ok: false, error: 'Kendaraan tidak ditemukan' }

  const { data: trip, error } = await supabase
    .from('trips')
    .insert({
      vehicle_id: parsed.data.vehicleId,
      started_at: new Date(startedAtMs).toISOString(),
      ended_at: new Date(endedAtMs).toISOString(),
      distance_m: stats.distanceM,
      duration_s: stats.durationS,
      avg_speed_kmh: stats.avgSpeedKmh,
      max_speed_kmh: stats.maxSpeedKmh,
      route_points: privacyTrimRoute(track.points),
    })
    .select()
    .single()

  if (error) {
    if (isMissingTripTable(error)) {
      return {
        ok: false,
        error:
          'Fitur perjalanan belum siap. Jalankan migrasi database add_trips.sql di Supabase.',
      }
    }
    return { ok: false, error: error.message }
  }

  // Trip distance adds to the estimated odometer; a manual speedometer entry
  // resets estimated_odometer to null so current_odometer wins.
  const base =
    typeof vehicle.estimated_odometer === 'number'
      ? vehicle.estimated_odometer
      : vehicle.current_odometer
  const estimated = Math.round((base + stats.distanceM / 1000) * 10) / 10
  await supabase
    .from('vehicles')
    .update({
      estimated_odometer: estimated,
      updated_at: new Date().toISOString(),
    })
    .eq('id', parsed.data.vehicleId)

  revalidatePath('/')
  revalidatePath('/trips')
  revalidatePath(`/trips/${trip.id}`)
  revalidatePath(`/vehicles/${parsed.data.vehicleId}`)
  return { ok: true, data: trip }
}
