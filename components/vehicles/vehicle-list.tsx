'use client'

import { Gauge } from 'lucide-react'
import Link from 'next/link'

import { Badge } from '@/components/ui/badge'
import { Card } from '@/components/ui/card'
import { UpdateOdometerTrigger } from '@/components/vehicles/update-odometer-sheet'
import { formatKm } from '@/lib/utils'
import { vehicleKind } from '@/lib/vehicle-kind'
import type { VehicleWithLastLog } from '@/types'

export function VehicleList({ vehicles }: { vehicles: VehicleWithLastLog[] }) {
  return (
    <ul className="grid grid-cols-1 gap-3 sm:grid-cols-2">
      {vehicles.map((vehicle) => {
        const kind = vehicleKind(vehicle.vehicle_type, vehicle.transmission_type)
        const VehicleIcon = kind.icon

        return (
          <li key={vehicle.id}>
            <Card className="flex items-center justify-between gap-3 p-4">
              <Link
                href={`/vehicles/${vehicle.id}`}
                className="flex min-w-0 flex-1 items-center gap-3 rounded-xl hover:opacity-80"
              >
                <VehicleIcon className="size-8 shrink-0 text-muted-foreground" aria-hidden="true" />
                <div className="min-w-0">
                  <p className="flex flex-wrap items-center gap-2 font-medium">
                    <span className="break-words">{vehicle.name}</span>
                    <Badge className="rounded-full bg-muted px-2 text-[10px] font-medium tracking-wide text-muted-foreground uppercase">
                      {kind.label}
                    </Badge>
                  </p>
                  <p className="text-base text-muted-foreground">{vehicle.license_plate}</p>
                  <p className="mt-1 flex items-center gap-1 text-base font-semibold tabular-nums">
                    <Gauge className="size-4" aria-hidden="true" />
                    {formatKm(vehicle.current_odometer)}
                  </p>
                  {vehicle.last_service_date ? (
                    <p className="text-xs text-muted-foreground">
                      Servis terakhir{' '}
                      {new Date(vehicle.last_service_date).toLocaleDateString('id-ID', {
                        day: 'numeric',
                        month: 'short',
                        year: 'numeric',
                      })}{' '}
                      · Rp{vehicle.last_total_cost.toLocaleString('id-ID')}
                    </p>
                  ) : null}
                </div>
              </Link>
              <UpdateOdometerTrigger
                vehicleId={vehicle.id}
                vehicleName={vehicle.name}
                currentOdometer={vehicle.current_odometer}
                className="shrink-0"
              />
            </Card>
          </li>
        )
      })}
    </ul>
  )
}
