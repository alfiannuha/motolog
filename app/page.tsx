import { Bike, CheckCircle2 } from 'lucide-react'
import { connection } from 'next/server'

import { logout } from '@/actions/auth'
import { getVehicles } from '@/actions/vehicles'
import { EmergencyFab } from '@/components/emergency/emergency-fab'
import { BottomNav } from '@/components/layout/bottom-nav'
import { NotificationToggle } from '@/components/pwa/notification-toggle'
import { NewVehicleDialog } from '@/components/vehicles/new-vehicle-dialog'
import { VehicleList } from '@/components/vehicles/vehicle-list'
import { Button } from '@/components/ui/button'
import { EmptyState } from '@/components/ui/empty-state'

export default async function DashboardPage({
  searchParams,
}: {
  searchParams: Promise<{ deleted?: string }>
}) {
  await connection()
  const [vehicles, { deleted }] = await Promise.all([getVehicles(), searchParams])

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 py-8 pb-28">
      <header className="mb-6 flex flex-wrap items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold">MotoLog</h1>
          <p className="text-base text-muted-foreground">Kelola kendaraan dan jadwal servismu.</p>
        </div>
        <div className="flex flex-wrap items-center gap-2">
          <NotificationToggle />
          <NewVehicleDialog />
          <form action={logout}>
            <Button
              type="submit"
              variant="outline"
              size="sm"
              aria-label="Keluar"
              title="Keluar"
            >
              Keluar
            </Button>
          </form>
        </div>
      </header>

      {deleted ? (
        <p className="mb-4 flex items-center gap-2 rounded-xl border border-safe/30 bg-safe/10 px-4 py-3 text-base text-safe">
          <CheckCircle2 className="size-4 shrink-0" />
          Kendaraan {deleted} berhasil dihapus.
        </p>
      ) : null}

      {vehicles.length === 0 ? (
        <EmptyState
          icon={Bike}
          title="Belum ada kendaraan"
          description="Tambahkan kendaraan pertamamu untuk mulai mencatat servis dan kilometer."
        />
      ) : (
        <VehicleList vehicles={vehicles} />
      )}

      <EmergencyFab />
      <BottomNav vehicleId={vehicles[0]?.id} />
    </main>
  )
}
