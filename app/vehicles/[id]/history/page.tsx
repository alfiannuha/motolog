import { ArrowLeft } from 'lucide-react'
import Link from 'next/link'
import { notFound } from 'next/navigation'
import { connection } from 'next/server'

import { getMaintenanceHistory, getVehicleDetailWithRules } from '@/actions/maintenance'
import { BottomNav } from '@/components/layout/bottom-nav'
import { ServiceHistory } from '@/components/logs/service-history'
import { VehicleHeader } from '@/components/vehicles/vehicle-header'

export default async function VehicleHistoryPage({
  params,
}: {
  params: Promise<{ id: string }>
}) {
  await connection()
  const { id } = await params

  const [detail, history] = await Promise.all([
    getVehicleDetailWithRules(id),
    getMaintenanceHistory(id),
  ])

  if (!detail) notFound()
  const { vehicle, parts } = detail

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 pt-6 pb-28">
      <Link
        href="/"
        className="mb-4 inline-flex min-h-12 items-center gap-1 text-base text-muted-foreground hover:text-foreground dark:hover:text-white"
      >
        <ArrowLeft className="size-4" aria-hidden="true" />
        Kembali
      </Link>

      <VehicleHeader vehicle={vehicle} odometerInteractive />

      <section>
        <h2 className="mb-3 text-base font-semibold uppercase tracking-wide text-muted-foreground">
          Riwayat Servis
        </h2>
        <ServiceHistory vehicleId={vehicle.id} logs={history} parts={parts} withFilters />
      </section>

      <BottomNav vehicleId={vehicle.id} />
    </main>
  )
}
