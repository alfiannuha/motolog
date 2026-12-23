'use client'

import { Gauge, Loader2, PencilLine } from 'lucide-react'
import Link from 'next/link'
import { useState, useTransition } from 'react'

import { updateOdometer } from '@/actions/vehicles'
import { BottomSheet } from '@/components/ui/bottom-sheet'
import { Badge } from '@/components/ui/badge'
import { Button } from '@/components/ui/button'
import { Card } from '@/components/ui/card'
import { NumberInput } from '@/components/ui/number-input'
import { useToast } from '@/components/ui/toast'
import { formatKm, parseAmountToNumber } from '@/lib/utils'
import { vehicleKind } from '@/lib/vehicle-kind'
import type { VehicleWithLastLog } from '@/types'

export function VehicleList({ vehicles }: { vehicles: VehicleWithLastLog[] }) {
  const toast = useToast()
  const [selected, setSelected] = useState<VehicleWithLastLog | null>(null)
  const [odometer, setOdometer] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()

  function openDialog(vehicle: VehicleWithLastLog) {
    setSelected(vehicle)
    setOdometer(String(vehicle.current_odometer))
    setError(null)
  }

  function closeDialog() {
    if (pending) return
    setSelected(null)
  }

  function submit() {
    if (!selected) return
    const value = parseAmountToNumber(odometer)
    startTransition(async () => {
      const result = await updateOdometer(selected.id, value)
      if (result.ok) {
        toast({ message: 'Kilometer diperbarui.' })
        setSelected(null)
      } else {
        setError(result.error)
      }
    })
  }

  return (
    <>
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
                <Button
                  type="button"
                  variant="outline"
                  size="sm"
                  onClick={() => openDialog(vehicle)}
                  className="shrink-0"
                >
                  <PencilLine className="size-4" aria-hidden="true" />
                  Update KM
                </Button>
              </Card>
            </li>
          )
        })}
      </ul>

      <BottomSheet
        open={selected != null}
        onOpenChange={(open) => (open ? undefined : closeDialog())}
        title={`Update Kilometer${selected ? ` — ${selected.name}` : ''}`}
        description={`Odometer saat ini ${selected ? formatKm(selected.current_odometer) : ''}. Tidak boleh lebih kecil.`}
        footer={
          <>
            <Button type="button" variant="ghost" onClick={closeDialog} disabled={pending}>
              Batal
            </Button>
            <Button type="button" onClick={submit} disabled={pending}>
              {pending ? <Loader2 className="size-4 animate-spin" /> : null}
              Simpan
            </Button>
          </>
        }
      >
        <NumberInput
          value={odometer}
          onChange={(event) => setOdometer(event.target.value)}
          onKeyDown={(event) => event.key === 'Enter' && submit()}
          aria-label="Kilometer terbaru"
          aria-invalid={error ? true : undefined}
          autoFocus
        />
        {error ? (
          <p role="alert" className="mt-2 text-base text-overdue">
            {error}
          </p>
        ) : null}
      </BottomSheet>
    </>
  )
}
