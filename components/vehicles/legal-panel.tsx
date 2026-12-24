'use client'

import {
  CalendarClock,
  FileWarning,
  IdCard,
  Loader2,
  Pencil,
  ShieldCheck,
  Wind,
} from 'lucide-react'
import { useRef, useState, useTransition } from 'react'

import { updateVehicleDocuments } from '@/actions/vehicles'
import { Badge } from '@/components/ui/badge'
import { FormError } from '@/components/ui/form-error'
import { DOCUMENT_FIELDS } from '@/lib/documents'
import type { DocumentFieldKey, VehicleDocuments } from '@/lib/documents'
import { getLegalStatus } from '@/lib/prediction'
import type { HealthStatus, Vehicle } from '@/types'

const fieldClass = 'field'

const STATUS_META: Record<
  HealthStatus,
  { label: string; badge: string }
> = {
  healthy: {
    label: 'Aman',
    badge: 'bg-safe/10 text-safe',
  },
  warning: {
    label: 'Segera',
    badge: 'bg-due/10 text-due',
  },
  critical: {
    label: 'Lewat',
    badge: 'bg-overdue/15 text-overdue',
  },
  unconfigured: {
    label: 'Belum diatur',
    badge: 'bg-muted text-muted-foreground',
  },
}

const DOCUMENT_ICONS: Record<DocumentFieldKey, typeof CalendarClock> = {
  taxDueDate: CalendarClock,
  plateDueDate: FileWarning,
  insuranceDueDate: ShieldCheck,
  emissionDueDate: Wind,
  simDueDate: IdCard,
}

function formatDate(value: string): string {
  return new Date(`${value.slice(0, 10)}T00:00:00`).toLocaleDateString('id-ID', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
  })
}

function countdown(days: number): string {
  if (days < 0) return `lewat ${Math.abs(days)} hari`
  if (days === 0) return `jatuh tempo hari ini`
  return `${days} hari lagi`
}

function LegalCard({
  icon: Icon,
  label,
  dueDate,
}: {
  icon: typeof CalendarClock
  label: string
  dueDate: string | null
}) {
  const status = getLegalStatus(dueDate)

  return (
    <div className="motion-rise rounded-xl border border-border p-4 bg-card">
      <div className="flex flex-wrap items-start justify-between gap-2">
        <div className="flex items-center gap-1.5 text-xs font-medium uppercase tracking-wide text-muted-foreground">
          <Icon className="size-3.5" aria-hidden="true" />
          {label}
        </div>
        {status ? (
          <Badge className={STATUS_META[status.status].badge}>
            {STATUS_META[status.status].label}
          </Badge>
        ) : null}
      </div>

      {dueDate && status ? (
        <>
          <p className="mt-2 font-semibold">{formatDate(dueDate)}</p>
          <p className="text-xs text-muted-foreground">{countdown(status.daysRemaining)}</p>
        </>
      ) : (
        <p className="mt-2 text-base text-muted-foreground">Belum diatur</p>
      )}
    </div>
  )
}

export function LegalPanel({
  vehicle,
  documents,
}: {
  vehicle: Vehicle
  documents: VehicleDocuments
}) {
  const [open, setOpen] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()
  const dialogRef = useRef<HTMLDialogElement>(null)
  const formRef = useRef<HTMLFormElement>(null)

  function show() {
    setError(null)
    setOpen(true)
    dialogRef.current?.showModal()
  }

  function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = new FormData(event.currentTarget)
    setError(null)
    startTransition(async () => {
      try {
        const result = await updateVehicleDocuments(vehicle.id, formData)
        if (result.ok) {
          dialogRef.current?.close()
          setOpen(false)
        } else {
          setError(result.error)
        }
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  return (
    <section id="dokumen" className="mb-8 scroll-mt-6">
      <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
        <h2 className="text-base font-semibold uppercase tracking-wide text-muted-foreground">
          Dokumen Kendaraan
        </h2>
        <button
          type="button"
          onClick={show}
          className="flex min-h-12 max-w-full items-center gap-1.5 rounded-lg border border-border px-3 py-1.5 text-xs font-medium hover:bg-muted"
        >
          <Pencil className="size-3.5" aria-hidden="true" />
          Atur dokumen
        </button>
      </div>

      <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
        {DOCUMENT_FIELDS.map((field) => (
          <LegalCard
            key={field.key}
            icon={DOCUMENT_ICONS[field.key]}
            label={field.label}
            dueDate={documents[field.key]}
          />
        ))}
      </div>

      <dialog
        ref={dialogRef}
        onClose={() => setOpen(false)}
        className="m-auto flex max-h-[92vh] w-[min(94vw,480px)] flex-col overflow-hidden rounded-2xl border border-border p-0 backdrop:bg-black/40 bg-card"
      >
        <h2 className="px-5 pt-5 text-lg font-semibold">Dokumen Kendaraan</h2>
        {open ? (
          <form ref={formRef} onSubmit={submit} className="flex min-h-0 flex-1 flex-col">
            <div className="grid flex-1 gap-3 overflow-y-auto px-5 py-4">
              {DOCUMENT_FIELDS.map((field) => (
                <label key={field.key} className="grid grid-cols-1 gap-1 text-base">
                  {field.label}
                  <input
                    name={field.key}
                    type="date"
                    defaultValue={documents[field.key] ?? ''}
                    className={fieldClass}
                  />
                  <span className="text-xs text-muted-foreground">{field.hint}</span>
                </label>
              ))}
            </div>

            <div className="grid gap-2 border-t border-border px-5 py-3">
              {error ? (
                <FormError
                  message={error}
                  onRetry={() => formRef.current?.requestSubmit()}
                />
              ) : null}
              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  onClick={() => dialogRef.current?.close()}
                  className="rounded-lg px-4 py-2 text-base hover:bg-muted"
                >
                  Batal
                </button>
                <button
                  type="submit"
                  disabled={pending}
                  className="flex min-h-12 items-center gap-2 rounded-xl bg-primary px-4 py-2.5 text-base font-medium text-primary-foreground disabled:opacity-50"
                >
                  {pending ? <Loader2 className="size-4 animate-spin" /> : null}
                  Simpan
                </button>
              </div>
            </div>
          </form>
        ) : null}
      </dialog>
    </section>
  )
}
