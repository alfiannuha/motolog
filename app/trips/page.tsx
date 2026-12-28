import { ArrowLeft } from 'lucide-react'
import Link from 'next/link'
import { connection } from 'next/server'

import { getTripsState } from '@/actions/trips'
import { getVehicles } from '@/actions/vehicles'
import { TripList } from '@/components/trips/trip-list'
import { TripRecorder } from '@/components/trips/trip-recorder'
import { Button } from '@/components/ui/button'
import { EmptyState } from '@/components/ui/empty-state'
import { GarageIllustration } from '@/components/illustrations/moto-illustrations'

export default async function TripsPage() {
  await connection()
  const [vehicles, tripData] = await Promise.all([
    getVehicles(),
    getTripsState(),
  ])
  const { trips, ready } = tripData

  const backLink = (
    <Link
      href="/"
      className="mb-4 inline-flex min-h-9 items-center gap-1 text-sm text-muted-foreground hover:text-foreground dark:hover:text-white"
    >
      <ArrowLeft className="size-4" aria-hidden="true" />
      Kembali
    </Link>
  )

  if (vehicles.length === 0) {
    return (
      <main className="mx-auto w-full max-w-3xl flex-1 px-4 pt-6 pb-28">
        {backLink}
        <h1 className="mb-6 text-2xl font-bold">Perjalanan</h1>
        <EmptyState
          illustration={<GarageIllustration />}
          title="Belum ada kendaraan"
          description="Tambahkan kendaraan terlebih dahulu sebelum merekam perjalanan."
          action={
            <Button asChild>
              <Link href="/">Ke Garasi</Link>
            </Button>
          }
        />
      </main>
    )
  }

  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 pt-6 pb-28">
      {backLink}
      <header className="mb-6">
        <h1 className="text-2xl font-bold">Perjalanan</h1>
        <p className="text-base text-muted-foreground">
          Rekam rute, lihat peta, dan bagikan statistik perjalanan.
        </p>
      </header>

      {ready ? (
        <TripRecorder
          vehicles={vehicles.map((vehicle) => ({
            id: vehicle.id,
            name: vehicle.name,
            current_odometer: vehicle.current_odometer,
            estimated_odometer: vehicle.estimated_odometer ?? null,
          }))}
        />
      ) : (
        <section className="mb-8 rounded-2xl border border-due/40 bg-due/10 p-4 text-sm text-due">
          <p className="font-semibold">Database perjalanan belum siap</p>
          <p className="mt-1">
            Jalankan file migrasi{' '}
            <code className="font-mono text-xs">supabase/migrations/add_trips.sql</code>{' '}
            di SQL Editor Supabase, lalu muat ulang halaman ini.
          </p>
        </section>
      )}

      <TripList trips={trips} />
    </main>
  )
}
