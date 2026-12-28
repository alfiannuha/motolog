'use client'

import { Loader2, Share2 } from 'lucide-react'
import { useState } from 'react'

import { Button } from '@/components/ui/button'
import { useToast } from '@/components/ui/toast'
import { renderTripImage, toTripImageData } from '@/lib/trip-image'
import type { TripImageSource } from '@/lib/trip-image'
import { shareOrDownloadImage } from '@/lib/trip-share'

export function ShareRouteButton({
  trip,
  className,
}: {
  trip: TripImageSource
  className?: string
}) {
  const [busy, setBusy] = useState(false)
  const toast = useToast()

  async function share() {
    setBusy(true)
    try {
      const blob = await renderTripImage(toTripImageData(trip), 'card')
      const vehicleName = trip.vehicle?.name ?? 'Kendaraan'
      const result = await shareOrDownloadImage(
        blob,
        `motolog-rute-${trip.id.slice(0, 8)}.png`,
        'Perjalanan MotoLog',
        `Rute ${vehicleName} · ${Math.round(trip.distance_m / 100) / 10} km`,
      )
      if (result === 'downloaded') {
        toast('Gambar rute diunduh sebagai cadangan.')
      }
    } catch {
      toast({ message: 'Gagal membagikan rute. Coba lagi.', kind: 'error' })
    } finally {
      setBusy(false)
    }
  }

  return (
    <Button
      type="button"
      variant="outline"
      className={className}
      onClick={() => void share()}
      disabled={busy}
      aria-label={`Bagikan rute ${trip.vehicle?.name ?? 'kendaraan'}`}
    >
      {busy ? (
        <Loader2 className="size-4 animate-spin" aria-hidden="true" />
      ) : (
        <Share2 className="size-4" aria-hidden="true" />
      )}
      Bagikan
    </Button>
  )
}
