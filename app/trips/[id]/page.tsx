import { ArrowLeft } from 'lucide-react'
import Link from 'next/link'
import { notFound } from 'next/navigation'
import { connection } from 'next/server'

import { getTrip } from '@/actions/trips'
import { RouteMap } from '@/components/trips/route-map'
import { ShareRouteButton } from '@/components/trips/share-route-button'
import { StatCardButton } from '@/components/trips/stat-card-dialog'
import {
  formatTripDate,
  formatTripDistance,
  formatTripDuration,
  formatTripSpeed,
} from '@/lib/trip'

export default async function TripDetailPage({
  params,
}: {
  params: Promise<{ id: string }>
}) {
  await connection()
  const { id } = await params
  const trip = await getTrip(id)
  if (!trip) notFound()

  const vehicleName = trip.vehicle?.name ?? 'Kendaraan'

  return (
    <main className="mx-auto flex min-h-dvh w-full max-w-xl flex-col bg-background pb-8">
      <section className="relative min-h-[52dvh] flex-1">
        <RouteMap
          points={trip.route_points}
          className="min-h-[52dvh] w-full"
        />
        <Link
          href="/trips"
          aria-label="Kembali ke daftar perjalanan"
          className="absolute top-[calc(env(safe-area-inset-top)+1rem)] left-4 grid size-12 place-items-center rounded-full bg-card/90 text-card-foreground shadow-lg ring-1 ring-border backdrop-blur transition-colors duration-150 hover:bg-muted"
        >
          <ArrowLeft className="size-5" aria-hidden="true" />
        </Link>
      </section>

      <section className="relative -mt-6 rounded-t-3xl border-t border-border bg-card px-5 pt-6 pb-8 text-card-foreground shadow-xl">
        <div className="flex items-start justify-between gap-3">
          <div className="min-w-0">
            {trip.vehicle?.license_plate ? (
              <p className="text-sm text-muted-foreground">
                {trip.vehicle.license_plate}
              </p>
            ) : null}
            <h1 className="text-2xl font-bold break-words">{vehicleName}</h1>
            <p className="mt-1 text-base text-muted-foreground">
              {formatTripDate(trip.started_at, true)}
            </p>
          </div>
          <span className="shrink-0 rounded-full bg-primary/10 px-3 py-1.5 text-sm font-semibold text-primary tabular-nums">
            {formatTripDistance(trip.distance_m)}
          </span>
        </div>

        <dl className="mt-5 grid grid-cols-3 gap-2">
          <div className="rounded-2xl border border-border bg-muted/30 p-3">
            <dt className="text-xs text-muted-foreground">Durasi</dt>
            <dd className="text-base font-bold tabular-nums break-words">
              {formatTripDuration(trip.duration_s)}
            </dd>
          </div>
          <div className="rounded-2xl border border-border bg-muted/30 p-3">
            <dt className="text-xs text-muted-foreground">Rata-rata</dt>
            <dd className="text-base font-bold tabular-nums break-words">
              {formatTripSpeed(trip.avg_speed_kmh)}
            </dd>
          </div>
          <div className="rounded-2xl border border-border bg-muted/30 p-3">
            <dt className="text-xs text-muted-foreground">Tertinggi</dt>
            <dd className="text-base font-bold tabular-nums break-words">
              {formatTripSpeed(trip.max_speed_kmh)}
            </dd>
          </div>
        </dl>

        <div className="mt-5 flex flex-wrap gap-2">
          <StatCardButton trip={trip} />
          <ShareRouteButton trip={trip} />
        </div>

        <p className="mt-4 text-sm text-muted-foreground">
          Rute dan lokasi hanya terlihat olehmu. 200 m awal dan akhir rute
          disembunyikan saat disimpan.
        </p>
      </section>
    </main>
  )
}
