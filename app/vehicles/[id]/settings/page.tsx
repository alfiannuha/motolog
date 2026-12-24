import { ArrowLeft } from 'lucide-react'
import Link from 'next/link'
import { notFound } from 'next/navigation'
import { connection } from 'next/server'

import { getVehicle } from '@/actions/vehicles'
import { BackupImport } from '@/components/backup/backup-import'
import { DeleteVehicleDialog } from '@/components/vehicles/delete-vehicle-dialog'
import { VehicleHeader } from '@/components/vehicles/vehicle-header'
import { VehicleTabs } from '@/components/vehicles/vehicle-tabs'
import { BottomNav } from '@/components/layout/bottom-nav'

export default async function VehicleSettingsPage({
  params,
}: {
  params: Promise<{ id: string }>
}) {
  await connection()
  const { id } = await params

  const vehicle = await getVehicle(id)
  if (!vehicle) notFound()

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 pt-6 pb-28">
      <Link
        href="/"
        className="mb-4 inline-flex min-h-12 items-center gap-1 text-base text-muted-foreground hover:text-foreground dark:hover:text-white"
      >
        <ArrowLeft className="size-4" />
        Kembali
      </Link>

      <VehicleHeader vehicle={vehicle} />
      <VehicleTabs vehicleId={vehicle.id} active="settings" />

      <div className="grid grid-cols-1 gap-6">
        <section className="rounded-2xl border border-border bg-card p-5">
          <h2 className="font-semibold">Cadangan &amp; pulihkan</h2>
          <p className="mt-1 text-base text-muted-foreground">
            Simpan semua catatan kendaraan, foto nota, dan dokumen sebagai satu
            file JSON. Ekspor ini juga dianjurkan saat penyimpanan perangkat
            hampir penuh.
          </p>
          <a
            href="/api/backup"
            download
            className="mt-4 inline-flex min-h-12 items-center justify-center rounded-xl bg-primary px-4 py-2.5 text-base font-medium text-primary-foreground hover:opacity-90"
          >
            Ekspor cadangan (JSON)
          </a>
          <BackupImport />
        </section>

        <DeleteVehicleDialog
          vehicleId={vehicle.id}
          vehicleName={vehicle.name}
          licensePlate={vehicle.license_plate}
        />
      </div>
      <BottomNav vehicleId={vehicle.id} />
    </main>
  )
}
