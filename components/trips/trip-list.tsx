import { MapPin } from 'lucide-react'
import Link from 'next/link'

import { ShareRouteButton } from '@/components/trips/share-route-button'
import { RouteMap } from '@/components/trips/route-map'
import { EmptyState } from '@/components/ui/empty-state'
import {
  formatTripDate,
  formatTripDistance,
  formatTripDuration,
  formatTripSpeed,
} from '@/lib/trip'
import type { TripWithVehicle } from '@/types'

const MONTH_FORMAT = new Intl.DateTimeFormat('id-ID', {
  month: 'long',
  year: 'numeric',
  timeZone: 'Asia/Jakarta',
})

function groupTrips(trips: TripWithVehicle[]) {
  const groups = new Map<string, TripWithVehicle[]>()
  for (const trip of trips) {
    const label = MONTH_FORMAT.format(new Date(trip.started_at))
    const existing = groups.get(label)
    if (existing) existing.push(trip)
    else groups.set(label, [trip])
  }
  return [...groups.entries()]
}

export function TripList({ trips }: { trips: TripWithVehicle[] }) {
  if (trips.length === 0) {
    return (
      <EmptyState
        icon={MapPin}
        title="Belum ada perjalanan"
        description="Ketuk Mulai saat berkendara. GPS merekam rute, jarak, dan kecepatan; kamu bisa menghentikannya kapan saja."
      />
    )
  }

  const currentMonth = MONTH_FORMAT.format(new Date())
  const groups = groupTrips(trips)

  return (
    <div className="space-y-8">
      {groups.map(([month, monthTrips], groupIndex) => (
        <section key={month} aria-labelledby={`trip-month-${groupIndex}`}>
          <h2
            id={`trip-month-${groupIndex}`}
            className="mb-3 text-base font-semibold uppercase tracking-wide text-muted-foreground"
          >
            {month === currentMonth ? 'Bulan Ini' : month}
          </h2>
          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
            {monthTrips.map((trip) => {
              const vehicleName = trip.vehicle?.name ?? 'Kendaraan'
              return (
                <article
                  key={trip.id}
                  className="motion-rise overflow-hidden rounded-2xl border border-border bg-card text-card-foreground"
                >
                  <Link
                    href={`/trips/${trip.id}`}
                    aria-label={`Lihat detail perjalanan ${vehicleName}`}
                    className="block outline-none focus-visible:ring-3 focus-visible:ring-ring/50"
                  >
                    <RouteMap
                      points={trip.route_points}
                      className="h-44 w-full"
                    />
                  </Link>
                  <div className="p-4">
                    <div className="flex items-start justify-between gap-3">
                      <div className="min-w-0">
                        <Link
                          href={`/trips/${trip.id}`}
                          className="block text-base font-semibold break-words hover:text-primary"
                        >
                          {vehicleName}
                        </Link>
                        <p className="text-sm text-muted-foreground">
                          {formatTripDate(trip.started_at, true)}
                        </p>
                      </div>
                      <span className="shrink-0 rounded-full bg-primary/10 px-3 py-1 text-sm font-semibold text-primary tabular-nums">
                        {formatTripDistance(trip.distance_m)}
                      </span>
                    </div>
                    <div className="mt-3 flex flex-wrap items-center justify-between gap-2">
                      <p className="text-sm text-muted-foreground">
                        {formatTripDuration(trip.duration_s)} ·{' '}
                        {formatTripSpeed(trip.avg_speed_kmh)}
                      </p>
                      <ShareRouteButton trip={trip} />
                    </div>
                  </div>
                </article>
              )
            })}
          </div>
        </section>
      ))}
    </div>
  )
}
