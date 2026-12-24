import { Gauge } from 'lucide-react'
import type { ReactNode } from 'react'

import { Badge } from '@/components/ui/badge'
import { Card } from '@/components/ui/card'
import { UpdateOdometerTrigger } from '@/components/vehicles/update-odometer-sheet'
import { formatKm } from '@/lib/utils'
import { vehicleKind } from '@/lib/vehicle-kind'
import type { Vehicle } from '@/types'

export function VehicleHeader({
  vehicle,
  children,
  odometerInteractive = false,
}: {
  vehicle: Vehicle
  children?: ReactNode
  odometerInteractive?: boolean
}) {
  const kind = vehicleKind(vehicle.vehicle_type, vehicle.transmission_type)
  const VehicleIcon = kind.icon

  return (
    <Card className="mb-4 p-5">
      <div className="flex items-center gap-3">
        <VehicleIcon className="size-10 shrink-0 text-muted-foreground" aria-hidden="true" />
        <div className="min-w-0">
          <div className="flex flex-wrap items-center gap-2">
            <h1 className="text-xl font-bold break-words">{vehicle.name}</h1>
            <Badge className="rounded-full bg-muted px-2 text-[10px] font-medium tracking-wide text-muted-foreground uppercase">
              {kind.label}
            </Badge>
          </div>
          <p className="text-base text-muted-foreground">
            {vehicle.license_plate}
            {vehicle.manufacture_year ? ` · ${vehicle.manufacture_year}` : ''}
          </p>
        </div>
      </div>

      {odometerInteractive ? (
        <div className="mt-3">
          <UpdateOdometerTrigger
            variant="odometer"
            vehicleId={vehicle.id}
            vehicleName={vehicle.name}
            currentOdometer={vehicle.current_odometer}
          />
        </div>
      ) : (
        <p className="mt-3 flex flex-wrap items-center gap-2 break-all text-[40px] leading-none font-bold tabular-nums">
          <Gauge className="size-7 shrink-0 text-muted-foreground" aria-hidden="true" />
          {formatKm(vehicle.current_odometer)}
        </p>
      )}

      {children ? <div className="mt-4">{children}</div> : null}
    </Card>
  )
}
