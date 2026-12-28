import { ArrowRight, CheckCircle2, Lock, MapPin } from 'lucide-react'
import Link from 'next/link'
import { connection } from 'next/server'

import { lockApp } from '@/actions/access'

import { getVehicleForecast } from '@/actions/forecast'
import { getVehicleDetailWithRules } from '@/actions/maintenance'
import { getVehicles } from '@/actions/vehicles'
import { EmergencyFab } from '@/components/emergency/emergency-fab'
import { GarageIllustration } from '@/components/illustrations/moto-illustrations'
import { BottomNav } from '@/components/layout/bottom-nav'
import { LogServiceButton } from '@/components/logs/log-service-dialog'
import { NotificationToggle } from '@/components/pwa/notification-toggle'
import { Button } from '@/components/ui/button'
import { EmptyState } from '@/components/ui/empty-state'
import { NewVehicleDialog } from '@/components/vehicles/new-vehicle-dialog'
import { PartHealthSummary } from '@/components/vehicles/part-health-summary'
import { PartStatusGrid } from '@/components/vehicles/part-status-grid'
import { UpdateOdometerTrigger } from '@/components/vehicles/update-odometer-sheet'
import { VehicleHeader } from '@/components/vehicles/vehicle-header'
import { VehicleList } from '@/components/vehicles/vehicle-list'

export default async function DashboardPage({
  searchParams,
}: {
  searchParams: Promise<{ deleted?: string; vehicle?: string }>
}) {
  await connection()
  const [vehicles, { deleted, vehicle: requestedVehicle }] = await Promise.all([
    getVehicles(),
    searchParams,
  ])
  const active =
    vehicles.find((vehicle) => vehicle.id === requestedVehicle) ?? vehicles[0]
  const [detail, forecast] = active
    ? await Promise.all([
        getVehicleDetailWithRules(active.id),
        getVehicleForecast(active.id),
      ])
    : [null, null]
  const others = active
    ? vehicles.filter((vehicle) => vehicle.id !== active.id)
    : []

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 pt-6 pb-28">
      <header className="mb-6 flex flex-wrap items-start justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold">Garasi</h1>
          <p className="text-base text-muted-foreground">
            Kendaraan aktif dan yang perlu diservis.
          </p>
        </div>
        <div className="flex flex-wrap items-center gap-2">
          <Button asChild variant="outline">
            <Link href="/trips">
              <MapPin className="size-4" aria-hidden="true" />
              Perjalanan
            </Link>
          </Button>
          <NotificationToggle />
          {vehicles.length > 0 ? <NewVehicleDialog /> : null}
          <form action={lockApp}>
            <Button
              type="submit"
              variant="outline"
              aria-label="Kunci aplikasi"
              title="Kunci aplikasi"
            >
              <Lock className="size-4" aria-hidden="true" />
              Kunci
            </Button>
          </form>
        </div>
      </header>

      {deleted ? (
        <p className="mb-4 flex items-center gap-2 rounded-xl border border-safe/30 bg-card px-4 py-3 text-base text-safe">
          <CheckCircle2 className="size-4 shrink-0" aria-hidden="true" />
          Kendaraan {deleted} berhasil dihapus.
        </p>
      ) : null}

      {!active || !detail ? (
        <EmptyState
          illustration={<GarageIllustration />}
          title="Belum ada kendaraan"
          description="Tambahkan kendaraan pertamamu untuk mulai mencatat servis dan kilometer."
          action={<NewVehicleDialog />}
        />
      ) : (
        <>
          {vehicles.length > 1 ? (
            <nav
              aria-label="Pilih kendaraan aktif"
              className="mb-4 flex gap-2 overflow-x-auto pb-1"
            >
              {vehicles.map((vehicle) => {
                const selected = vehicle.id === active.id
                return (
                  <Link
                    key={vehicle.id}
                    href={`/?vehicle=${vehicle.id}`}
                    aria-current={selected ? 'page' : undefined}
                    className={`flex min-h-12 shrink-0 items-center gap-2 rounded-xl border px-4 py-2 text-base font-medium transition-colors duration-150 ${
                      selected
                        ? 'border-primary bg-primary/15 text-foreground'
                        : 'border-border bg-card text-muted-foreground hover:bg-muted hover:text-foreground'
                    }`}
                  >
                    {vehicle.name}
                    <span className="text-xs font-normal text-muted-foreground">
                      {vehicle.license_plate}
                    </span>
                  </Link>
                )
              })}
            </nav>
          ) : null}

          <VehicleHeader vehicle={detail.vehicle} odometerInteractive>
            <div className="flex flex-wrap gap-2">
              <LogServiceButton
                vehicleId={detail.vehicle.id}
                currentOdometer={detail.vehicle.current_odometer}
                parts={detail.parts}
              />
              <UpdateOdometerTrigger
                vehicleId={detail.vehicle.id}
                vehicleName={detail.vehicle.name}
                currentOdometer={detail.vehicle.current_odometer}
              />
              <Button asChild variant="outline">
                <Link href={`/vehicles/${detail.vehicle.id}`}>
                  Detail kendaraan
                  <ArrowRight className="size-4" aria-hidden="true" />
                </Link>
              </Button>
            </div>
          </VehicleHeader>

          <section className="mb-8">
            <h2 className="mb-3 text-base font-semibold uppercase tracking-wide text-muted-foreground">
              Paling mendesak
            </h2>
            <PartHealthSummary
              parts={detail.parts.slice(0, 3)}
              forecasts={forecast?.parts}
              dailyKm={forecast?.dailyKm}
              vehicleId={detail.vehicle.id}
              currentOdometer={detail.vehicle.current_odometer}
            />
          </section>

          {detail.parts.length > 0 ? (
            <section className="mb-8">
              <h2 className="mb-3 text-base font-semibold uppercase tracking-wide text-muted-foreground">
                Semua komponen
              </h2>
              <PartStatusGrid parts={detail.parts} />
            </section>
          ) : null}

          {others.length > 0 ? (
            <section>
              <h2 className="mb-3 text-base font-semibold uppercase tracking-wide text-muted-foreground">
                Kendaraan lain
              </h2>
              <VehicleList vehicles={others} />
            </section>
          ) : null}
        </>
      )}

      <EmergencyFab />
      <BottomNav vehicleId={active?.id} />
    </main>
  )
}
