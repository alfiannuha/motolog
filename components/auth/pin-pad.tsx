'use client'

import { Delete, Loader2 } from 'lucide-react'
import { useRouter } from 'next/navigation'
import { useState } from 'react'

import { submitPin } from '@/actions/access'
import { cn } from '@/lib/utils'

const PIN_LENGTH = 6
const KEYS = ['1', '2', '3', '4', '5', '6', '7', '8', '9', 'empty', '0', 'delete']

export function PinPad() {
  const router = useRouter()
  const [digits, setDigits] = useState('')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState<string | null>(null)

  async function verify(pin: string) {
    setBusy(true)
    setError(null)
    try {
      const result = await submitPin(pin)
      if (result.ok) {
        router.replace('/')
        router.refresh()
        return
      }
      setError(result.error)
      setDigits('')
    } catch {
      setError('Gagal memeriksa PIN. Coba lagi.')
      setDigits('')
    } finally {
      setBusy(false)
    }
  }

  function press(digit: string) {
    if (busy) return
    setError(null)
    const next = (digits + digit).slice(0, PIN_LENGTH)
    setDigits(next)
    if (next.length === PIN_LENGTH) void verify(next)
  }

  function erase() {
    if (busy) return
    setDigits((current) => current.slice(0, -1))
    setError(null)
  }

  return (
    <div className="rounded-3xl border border-border bg-card p-5 text-card-foreground shadow-sm">
      <div
        role="status"
        aria-live="polite"
        aria-label={`${digits.length} dari ${PIN_LENGTH} angka terisi`}
        className="mb-5 flex min-h-5 items-center justify-center gap-3"
      >
        {Array.from({ length: PIN_LENGTH }, (_, index) => (
          <span
            key={index}
            aria-hidden="true"
            className={cn(
              'size-3.5 rounded-full border-2 transition-colors duration-150',
              index < digits.length
                ? 'border-primary bg-primary'
                : error
                  ? 'border-destructive'
                  : 'border-border',
            )}
          />
        ))}
      </div>

      <p
        role="alert"
        aria-live="assertive"
        className="mb-4 min-h-6 text-center text-sm font-medium text-destructive"
      >
        {error}
      </p>

      <div
        role="group"
        aria-label="Papan angka PIN"
        className="grid grid-cols-3 gap-3"
      >
        {KEYS.map((key) => {
          if (key === 'empty') {
            return <span key={key} aria-hidden="true" />
          }
          if (key === 'delete') {
            return (
              <button
                key={key}
                type="button"
                onClick={erase}
                disabled={busy || digits.length === 0}
                aria-label="Hapus angka terakhir"
                className="grid min-h-16 place-items-center rounded-2xl border border-border bg-background text-foreground transition-colors duration-150 hover:bg-muted disabled:opacity-40"
              >
                <Delete className="size-6" aria-hidden="true" />
              </button>
            )
          }
          return (
            <button
              key={key}
              type="button"
              onClick={() => press(key)}
              disabled={busy}
              aria-label={`Angka ${key}`}
              className="min-h-16 rounded-2xl border border-border bg-background text-2xl font-semibold text-foreground tabular-nums transition-colors duration-150 hover:bg-muted active:translate-y-px disabled:opacity-50"
            >
              {key}
            </button>
          )
        })}
      </div>

      {busy ? (
        <p className="mt-4 flex items-center justify-center gap-2 text-sm text-muted-foreground">
          <Loader2 className="size-4 animate-spin" aria-hidden="true" />
          Memeriksa PIN…
        </p>
      ) : null}
    </div>
  )
}
