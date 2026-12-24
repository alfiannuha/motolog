'use client'

import { Delete, Gauge, Loader2 } from 'lucide-react'
import { useRouter } from 'next/navigation'
import { useState, useTransition } from 'react'

import { correctVehicleOdometer, updateOdometer } from '@/actions/vehicles'
import { BottomSheet } from '@/components/ui/bottom-sheet'
import { Button } from '@/components/ui/button'
import { FormError } from '@/components/ui/form-error'
import { useToast } from '@/components/ui/toast'
import { enqueueOutbox, newOutboxEntry, notifyStorageCheck } from '@/lib/outbox'
import { cn, formatKm, parseAmountToNumber } from '@/lib/utils'

export function UpdateOdometerSheet({
  open,
  onOpenChange,
  vehicleId,
  vehicleName,
  currentOdometer,
}: {
  open: boolean
  onOpenChange: (open: boolean) => void
  vehicleId: string
  vehicleName: string
  currentOdometer: number
}) {
  const toast = useToast()
  const router = useRouter()
  const [mode, setMode] = useState<'update' | 'correct'>('update')
  const [value, setValue] = useState(() => String(currentOdometer))
  const [corrected, setCorrected] = useState(() => String(currentOdometer))
  const [reason, setReason] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [confirm, setConfirm] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()

  function pressKey(key: string) {
    setError(null)
    setConfirm(null)
    if (key === 'back') setValue((current) => current.slice(0, -1))
    else if (key === 'clear') setValue('')
    else setValue((current) => (current === '0' ? key : `${current}${key}`.slice(0, 7)))
  }

  function submitUpdate(confirmSpike = false) {
    const number = Number(value)
    if (!value || !Number.isInteger(number) || number < 0) {
      setError('Odometer harus bilangan bulat positif')
      return
    }
    if (!navigator.onLine && !confirmSpike) {
      const entry = newOutboxEntry('odometer', {
        vehicleId,
        label: `Update km ${vehicleName} · ${formatKm(number)}`,
        payload: { odometer: number },
      })
      if (enqueueOutbox(entry)) {
        toast({ message: 'Offline — update km masuk antrean (Belum tersinkron).' })
        onOpenChange(false)
      } else {
        setError('Penyimpanan perangkat penuh. Ekspor cadangan lalu coba lagi.')
        notifyStorageCheck()
      }
      return
    }
    setError(null)
    startTransition(async () => {
      try {
        const result = await updateOdometer(vehicleId, number, confirmSpike)
        if (result.ok) {
          toast({ message: 'Kilometer diperbarui.' })
          onOpenChange(false)
          router.refresh()
        } else if (result.requiresConfirmation) {
          setConfirm(result.error)
        } else {
          setError(result.error)
        }
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  function submitCorrection() {
    const number = parseAmountToNumber(corrected)
    if (!Number.isInteger(number) || number < 0) {
      setError('Odometer harus bilangan bulat positif')
      return
    }
    setError(null)
    startTransition(async () => {
      try {
        const result = await correctVehicleOdometer(vehicleId, number, reason)
        if (result.ok) {
          toast({ message: 'Odometer dikoreksi.' })
          onOpenChange(false)
          router.refresh()
        } else {
          setError(result.error)
        }
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  const title = mode === 'update' ? 'Update Kilometer' : 'Koreksi Odometer'
  const description =
    mode === 'update'
      ? `Odometer ${vehicleName} saat ini ${formatKm(currentOdometer)}.`
      : 'Untuk salah ketik atau ganti speedometer. Alasan akan dicatat.'

  return (
    <BottomSheet
      open={open}
      onOpenChange={(next) => {
        if (!pending) onOpenChange(next)
      }}
      title={title}
      description={description}
      footer={
        mode === 'update' ? (
          confirm ? (
            <>
              <Button
                type="button"
                variant="ghost"
                onClick={() => setConfirm(null)}
                disabled={pending}
              >
                Batal
              </Button>
              <Button type="button" onClick={() => submitUpdate(true)} disabled={pending}>
                {pending ? <Loader2 className="size-4 animate-spin" /> : null}
                Tetap simpan
              </Button>
            </>
          ) : (
            <>
              <Button
                type="button"
                variant="ghost"
                onClick={() => onOpenChange(false)}
                disabled={pending}
              >
                Batal
              </Button>
              <Button type="button" onClick={() => submitUpdate()} disabled={pending}>
                {pending ? <Loader2 className="size-4 animate-spin" /> : null}
                Simpan
              </Button>
            </>
          )
        ) : (
          <>
            <Button
              type="button"
              variant="ghost"
              onClick={() => {
                setMode('update')
                setError(null)
              }}
              disabled={pending}
            >
              Kembali
            </Button>
            <Button type="button" onClick={submitCorrection} disabled={pending}>
              {pending ? <Loader2 className="size-4 animate-spin" /> : null}
              Simpan koreksi
            </Button>
          </>
        )
      }
    >
      {mode === 'update' ? (
        <div className="grid grid-cols-1 gap-3">
          <div className="rounded-2xl bg-muted px-4 py-4 text-center">
            <p
              aria-live="polite"
              className="flex items-baseline justify-center gap-1 text-[40px] leading-none font-bold tabular-nums"
            >
              {value ? Number(value).toLocaleString('id-ID') : '0'}
              <span className="text-base font-medium text-muted-foreground">km</span>
            </p>
            {confirm ? (
              <p className="mt-2 text-sm font-medium text-due">{confirm}</p>
            ) : null}
          </div>

          <div className="grid grid-cols-3 gap-2" role="group" aria-label="Keypad kilometer">
            {['1', '2', '3', '4', '5', '6', '7', '8', '9'].map((digit) => (
              <button
                key={digit}
                type="button"
                onClick={() => pressKey(digit)}
                className="min-h-14 rounded-xl bg-muted text-xl font-semibold transition-colors duration-150 active:bg-secondary"
              >
                {digit}
              </button>
            ))}
            <button
              type="button"
              onClick={() => pressKey('clear')}
              aria-label="Hapus semua angka"
              className="min-h-14 rounded-xl bg-muted text-base font-medium text-muted-foreground transition-colors duration-150 active:bg-secondary"
            >
              C
            </button>
            <button
              type="button"
              onClick={() => pressKey('0')}
              className="min-h-14 rounded-xl bg-muted text-xl font-semibold transition-colors duration-150 active:bg-secondary"
            >
              0
            </button>
            <button
              type="button"
              onClick={() => pressKey('back')}
              aria-label="Hapus satu angka"
              className="grid min-h-14 place-items-center rounded-xl bg-muted text-muted-foreground transition-colors duration-150 active:bg-secondary"
            >
              <Delete className="size-5" aria-hidden="true" />
            </button>
          </div>

          {error ? (
            <FormError message={error} onRetry={() => submitUpdate()} />
          ) : null}

          <button
            type="button"
            onClick={() => {
              setMode('correct')
              setError(null)
              setConfirm(null)
            }}
            className="min-h-12 text-base font-medium text-primary underline-offset-4 hover:underline"
          >
            Koreksi odometer
          </button>
        </div>
      ) : (
        <div className="grid grid-cols-1 gap-3">
          <label className="grid grid-cols-1 gap-1 text-base">
            Odometer yang benar (km)
            <input
              type="text"
              inputMode="numeric"
              value={corrected}
              onChange={(event) => setCorrected(event.target.value)}
              className="field tabular-nums"
            />
          </label>
          <label className="grid grid-cols-1 gap-1 text-base">
            Alasan koreksi
            <textarea
              rows={3}
              maxLength={500}
              value={reason}
              onChange={(event) => setReason(event.target.value)}
              placeholder="Contoh: salah ketik, ganti speedometer"
              className="field"
            />
          </label>
          {error ? (
            <FormError message={error} onRetry={submitCorrection} />
          ) : null}
          <p className="text-xs text-muted-foreground">
            Koreksi boleh menurunkan angka. Gunakan hanya saat angka salah atau
            speedometer diganti.
          </p>
        </div>
      )}
    </BottomSheet>
  )
}

export function UpdateOdometerTrigger({
  vehicleId,
  vehicleName,
  currentOdometer,
  variant = 'button',
  className,
}: {
  vehicleId: string
  vehicleName: string
  currentOdometer: number
  variant?: 'button' | 'odometer'
  className?: string
}) {
  const [open, setOpen] = useState(false)

  return (
    <>
      {variant === 'odometer' ? (
        <button
          type="button"
          onClick={() => setOpen(true)}
          aria-label={`Update kilometer ${vehicleName}, sekarang ${formatKm(currentOdometer)}`}
          className={cn(
            'flex min-h-12 max-w-full flex-wrap items-center gap-2 break-all rounded-xl text-[40px] leading-none font-bold tabular-nums transition-opacity duration-150 hover:opacity-80',
            className,
          )}
        >
          <Gauge className="size-7 shrink-0 text-muted-foreground" aria-hidden="true" />
          {formatKm(currentOdometer)}
        </button>
      ) : (
        <Button
          type="button"
          variant="outline"
          onClick={() => setOpen(true)}
          className={className}
        >
          <Gauge className="size-4" aria-hidden="true" />
          Update KM
        </Button>
      )}
      {open ? (
        <UpdateOdometerSheet
          open
          onOpenChange={(next) => {
            if (!next) setOpen(false)
          }}
          vehicleId={vehicleId}
          vehicleName={vehicleName}
          currentOdometer={currentOdometer}
        />
      ) : null}
    </>
  )
}
