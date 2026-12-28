'use client'

import { Image as ImageIcon, Loader2, Share2, Upload } from 'lucide-react'
import { useEffect, useRef, useState } from 'react'

import { BottomSheet } from '@/components/ui/bottom-sheet'
import { Button } from '@/components/ui/button'
import { useToast } from '@/components/ui/toast'
import { renderTripImage, toTripImageData } from '@/lib/trip-image'
import type { TripImageSource, TripImageVariant } from '@/lib/trip-image'
import { shareOrDownloadImage } from '@/lib/trip-share'

const VARIANTS: { key: TripImageVariant; label: string }[] = [
  { key: 'photo', label: 'Foto Latar' },
  { key: 'card', label: 'Kartu Saja' },
  { key: 'sticker', label: 'Stiker Transparan' },
]

export function StatCardButton({ trip }: { trip: TripImageSource }) {
  const toast = useToast()
  const [open, setOpen] = useState(false)
  const [variant, setVariant] = useState<TripImageVariant>('card')
  const [photo, setPhoto] = useState<File | null>(null)
  const [blob, setBlob] = useState<Blob | null>(null)
  const [previewUrl, setPreviewUrl] = useState<string | null>(null)
  const [rendering, setRendering] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [sharing, setSharing] = useState(false)
  const previewUrlRef = useRef<string | null>(null)

  useEffect(() => {
    return () => {
      if (previewUrlRef.current) URL.revokeObjectURL(previewUrlRef.current)
    }
  }, [])

  useEffect(() => {
    if (!open) return
    let cancelled = false
    Promise.resolve()
      .then(() => {
        if (cancelled) return
        setRendering(true)
        setError(null)
        return renderTripImage(toTripImageData(trip), variant, photo)
      })
      .then((next) => {
        if (cancelled || !next) return
        const url = URL.createObjectURL(next)
        if (previewUrlRef.current) URL.revokeObjectURL(previewUrlRef.current)
        previewUrlRef.current = url
        setPreviewUrl(url)
        setBlob(next)
      })
      .catch(() => {
        if (cancelled) return
        if (previewUrlRef.current) {
          URL.revokeObjectURL(previewUrlRef.current)
          previewUrlRef.current = null
        }
        setPreviewUrl(null)
        setBlob(null)
        setError('Gagal membuat gambar. Coba lagi.')
      })
      .finally(() => {
        if (!cancelled) setRendering(false)
      })
    return () => {
      cancelled = true
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open, trip.id, variant, photo])

  const filename = `motolog-stat-${trip.id.slice(0, 8)}-${variant}.png`

  async function share() {
    if (!blob) return
    setSharing(true)
    try {
      const vehicleName = trip.vehicle?.name ?? 'Kendaraan'
      const result = await shareOrDownloadImage(
        blob,
        filename,
        'Pamer Stat MotoLog',
        `Perjalanan ${vehicleName}`,
      )
      if (result === 'downloaded') {
        toast('Gambar diunduh sebagai cadangan.')
      }
    } catch {
      toast({ message: 'Gagal membagikan gambar. Coba lagi.', kind: 'error' })
    } finally {
      setSharing(false)
    }
  }

  return (
    <>
      <Button type="button" variant="outline" onClick={() => setOpen(true)}>
        <ImageIcon className="size-4" aria-hidden="true" />
        Pamer Stat
      </Button>

      <BottomSheet
        open={open}
        onOpenChange={setOpen}
        title="Pamer Stat"
        description="Gambar 1080 × 1920. Pilih gaya lalu bagikan atau unduh."
        footer={
          <>
            {previewUrl ? (
              <Button asChild variant="outline">
                <a href={previewUrl} download={filename}>
                  Unduh gambar
                </a>
              </Button>
            ) : (
              <Button type="button" variant="outline" disabled>
                Unduh gambar
              </Button>
            )}
            <Button
              type="button"
              onClick={() => void share()}
              disabled={!blob || sharing || rendering}
            >
              {sharing ? (
                <Loader2 className="size-4 animate-spin" aria-hidden="true" />
              ) : (
                <Share2 className="size-4" aria-hidden="true" />
              )}
              Bagikan
            </Button>
          </>
        }
      >
        <div className="flex gap-2 overflow-x-auto pb-1" role="tablist" aria-label="Gaya Pamer Stat">
          {VARIANTS.map((item) => (
            <Button
              key={item.key}
              type="button"
              role="tab"
              aria-selected={variant === item.key}
              variant={variant === item.key ? 'default' : 'outline'}
              className="shrink-0 rounded-full"
              onClick={() => setVariant(item.key)}
            >
              {item.label}
            </Button>
          ))}
        </div>

        {variant === 'photo' ? (
          <div className="mt-3">
            <Button asChild variant="outline">
              <label className="cursor-pointer">
                <Upload className="size-4" aria-hidden="true" />
                {photo ? 'Ganti foto latar' : 'Pilih foto latar'}
                <input
                  type="file"
                  accept="image/*"
                  className="sr-only"
                  onChange={(event) => {
                    const file = event.target.files?.[0] ?? null
                    setPhoto(file && file.type.startsWith('image/') ? file : null)
                  }}
                />
              </label>
            </Button>
            {photo ? (
              <p className="mt-2 text-sm break-all text-muted-foreground">
                {photo.name}
              </p>
            ) : (
              <p className="mt-2 text-sm text-muted-foreground">
                Tanpa foto, latar memakai gradasi bawaan.
              </p>
            )}
          </div>
        ) : null}

        <div className="mx-auto mt-4 w-full max-w-[260px]">
          <div className="relative aspect-[9/16] w-full overflow-hidden rounded-2xl border border-border bg-muted/40">
            {previewUrl ? (
              // Blob preview URL is local and short-lived, so next/image cannot optimize it.
              // eslint-disable-next-line @next/next/no-img-element
              <img
                src={previewUrl}
                alt={`Pratinjau Pamer Stat gaya ${VARIANTS.find((item) => item.key === variant)?.label ?? variant}`}
                className="size-full object-contain"
              />
            ) : null}
            {rendering ? (
              <div className="absolute inset-0 grid place-items-center bg-card/60">
                <Loader2 className="size-6 animate-spin" aria-hidden="true" />
              </div>
            ) : null}
          </div>
          {error ? (
            <p role="alert" className="mt-3 text-sm font-medium text-overdue">
              {error}
            </p>
          ) : null}
        </div>
      </BottomSheet>
    </>
  )
}
