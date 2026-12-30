'use server'

import { randomBytes } from 'node:crypto'
import { revalidatePath } from 'next/cache'
import { z } from 'zod'

import { createServerClient } from '@/lib/supabase/server'
import { privacyTrimRoute } from '@/lib/trip'
import type { TripPoint } from '@/lib/trip'
import type { ActionResult, Tables } from '@/types'

const UUID_RE =
  /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i
const TOKEN_RE = /^[A-Za-z0-9_-]{20,128}$/

export type RideShare = Tables<'ride_shares'>
export type PublicRideShare = Pick<
  RideShare,
  | 'title'
  | 'hide_endpoints'
  | 'route_points'
  | 'distance_m'
  | 'duration_s'
  | 'avg_speed_kmh'
  | 'max_speed_kmh'
  | 'started_at'
  | 'ended_at'
  | 'expires_at'
  | 'created_at'
>

const shareSchema = z.object({
  title: z
    .string()
    .trim()
    .max(150, 'Judul maksimal 150 karakter')
    .optional()
    .default(''),
  isPublic: z.boolean().optional().default(false),
  hideEndpoints: z.boolean().optional().default(true),
  expiresAt: z
    .string()
    .nullable()
    .optional()
    .transform((value) => (value && value.length > 0 ? value : null)),
})

function parseExpiry(value: string | null): number | null | 'invalid' {
  if (value == null) return null
  const ms = Date.parse(value)
  if (Number.isNaN(ms)) return 'invalid'
  return ms
}

function shareRoute(
  routePoints: TripPoint[],
  hideEndpoints: boolean,
): TripPoint[] {
  // Stored trip routes are already trimmed 200 m at save time; hiding
  // endpoints trims another 200 m so start/end areas stay private too.
  return hideEndpoints ? privacyTrimRoute(routePoints) : routePoints
}

function cleanTitle(raw: string, fallback: string): string {
  const title = raw.trim()
  return title.length > 0 ? title : fallback
}

export async function listRideShares(tripId: string): Promise<RideShare[]> {
  if (!UUID_RE.test(tripId)) return []
  const supabase = await createServerClient()
  const { data, error } = await supabase
    .from('ride_shares')
    .select('*')
    .eq('trip_id', tripId)
    .order('created_at', { ascending: false })
  if (error) throw new Error(error.message)
  return data ?? []
}

export async function createRideShare(
  input: Record<string, unknown>,
): Promise<ActionResult<RideShare>> {
  const tripId = String(input.tripId ?? '')
  if (!UUID_RE.test(tripId)) {
    return { ok: false, error: 'Perjalanan tidak valid' }
  }
  const parsed = shareSchema.safeParse(input)
  if (!parsed.success) {
    return { ok: false, error: parsed.error.issues[0].message }
  }
  const expiry = parseExpiry(parsed.data.expiresAt)
  if (expiry === 'invalid') {
    return { ok: false, error: 'Tanggal kedaluwarsa tidak valid' }
  }
  if (expiry != null && expiry <= Date.now()) {
    return { ok: false, error: 'Tanggal kedaluwarsa harus di masa depan' }
  }

  const supabase = await createServerClient()
  const { data: trip, error: tripError } = await supabase
    .from('trips')
    .select('*')
    .eq('id', tripId)
    .maybeSingle()
  if (tripError) return { ok: false, error: tripError.message }
  if (!trip) return { ok: false, error: 'Perjalanan tidak ditemukan' }

  const rawRoute = Array.isArray(trip.route_points)
    ? (trip.route_points as unknown as TripPoint[])
    : []
  const route = shareRoute(rawRoute, parsed.data.hideEndpoints)
  if (rawRoute.length >= 2 && route.length < 2) {
    return {
      ok: false,
      error: 'Rute terlalu pendek untuk dibagikan dengan pengaturan privasi ini',
    }
  }
  const token = randomBytes(24).toString('base64url')
  const { data, error } = await supabase
    .from('ride_shares')
    .insert({
      trip_id: trip.id,
      token,
      title: cleanTitle(parsed.data.title, 'Perjalanan MotoLog'),
      is_public: parsed.data.isPublic,
      hide_endpoints: parsed.data.hideEndpoints,
      expires_at:
        expiry == null ? null : new Date(expiry as number).toISOString(),
      route_points: route,
      distance_m: trip.distance_m,
      duration_s: trip.duration_s,
      avg_speed_kmh: trip.avg_speed_kmh,
      max_speed_kmh: trip.max_speed_kmh,
      started_at: trip.started_at,
      ended_at: trip.ended_at,
      updated_at: new Date().toISOString(),
    })
    .select()
    .single()
  if (error) return { ok: false, error: error.message }
  revalidatePath(`/trips/${tripId}`)
  return { ok: true, data }
}

export async function updateRideShare(
  input: Record<string, unknown>,
): Promise<ActionResult<RideShare>> {
  const shareId = String(input.shareId ?? '')
  if (!UUID_RE.test(shareId)) {
    return { ok: false, error: 'Tautan tidak valid' }
  }
  const parsed = shareSchema.safeParse(input)
  if (!parsed.success) {
    return { ok: false, error: parsed.error.issues[0].message }
  }
  const expiry = parseExpiry(parsed.data.expiresAt)
  if (expiry === 'invalid') {
    return { ok: false, error: 'Tanggal kedaluwarsa tidak valid' }
  }
  if (expiry != null && expiry <= Date.now()) {
    return { ok: false, error: 'Tanggal kedaluwarsa harus di masa depan' }
  }

  const supabase = await createServerClient()
  const { data: existing, error: fetchError } = await supabase
    .from('ride_shares')
    .select('*')
    .eq('id', shareId)
    .maybeSingle()
  if (fetchError) return { ok: false, error: fetchError.message }
  if (!existing) return { ok: false, error: 'Tautan tidak ditemukan' }
  if (existing.revoked_at) {
    return { ok: false, error: 'Tautan sudah dicabut' }
  }

  let routePoints = existing.route_points
  if (existing.hide_endpoints !== parsed.data.hideEndpoints) {
    const { data: trip, error: tripError } = await supabase
      .from('trips')
      .select('route_points')
      .eq('id', existing.trip_id)
      .maybeSingle()
    if (tripError) return { ok: false, error: tripError.message }
    const raw = Array.isArray(trip?.route_points)
      ? (trip.route_points as unknown as TripPoint[])
      : []
    routePoints = shareRoute(raw, parsed.data.hideEndpoints)
    if (raw.length >= 2 && routePoints.length < 2) {
      return {
        ok: false,
        error: 'Rute terlalu pendek untuk dibagikan dengan pengaturan privasi ini',
      }
    }
  }

  const { data, error } = await supabase
    .from('ride_shares')
    .update({
      title: cleanTitle(parsed.data.title, 'Perjalanan MotoLog'),
      is_public: parsed.data.isPublic,
      hide_endpoints: parsed.data.hideEndpoints,
      expires_at:
        expiry == null ? null : new Date(expiry as number).toISOString(),
      route_points: routePoints,
      updated_at: new Date().toISOString(),
    })
    .eq('id', shareId)
    .select()
    .single()
  if (error) return { ok: false, error: error.message }
  revalidatePath(`/trips/${existing.trip_id}`)
  return { ok: true, data }
}

export async function revokeRideShare(
  shareId: string,
): Promise<ActionResult<RideShare>> {
  if (!UUID_RE.test(shareId)) {
    return { ok: false, error: 'Tautan tidak valid' }
  }
  const supabase = await createServerClient()
  const { data, error } = await supabase
    .from('ride_shares')
    .update({ revoked_at: new Date().toISOString() })
    .eq('id', shareId)
    .is('revoked_at', null)
    .select()
    .maybeSingle()
  if (error) return { ok: false, error: error.message }
  if (!data) return { ok: false, error: 'Tautan tidak ditemukan' }
  revalidatePath(`/trips/${data.trip_id}`)
  return { ok: true, data }
}

export type PublicShareResult =
  | { status: 'ok'; share: PublicRideShare }
  | { status: 'not_found' | 'revoked' | 'expired' | 'private' }

export async function getPublicRideShare(
  token: string,
): Promise<PublicShareResult> {
  if (!TOKEN_RE.test(token)) return { status: 'not_found' }
  const supabase = await createServerClient()
  const { data, error } = await supabase
    .from('ride_shares')
    .select('*')
    .eq('token', token)
    .maybeSingle()
  if (error || !data) return { status: 'not_found' }
  if (data.revoked_at) return { status: 'revoked' }
  if (data.expires_at && Date.parse(data.expires_at) <= Date.now()) {
    return { status: 'expired' }
  }
  if (!data.is_public) return { status: 'private' }
  return {
    status: 'ok',
    share: {
      title: data.title,
      hide_endpoints: data.hide_endpoints,
      route_points: data.route_points,
      distance_m: data.distance_m,
      duration_s: data.duration_s,
      avg_speed_kmh: data.avg_speed_kmh,
      max_speed_kmh: data.max_speed_kmh,
      started_at: data.started_at,
      ended_at: data.ended_at,
      expires_at: data.expires_at,
      created_at: data.created_at,
    },
  }
}
