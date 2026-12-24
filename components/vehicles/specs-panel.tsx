'use client'

import { Droplet, Loader2, Pencil, Settings2 } from 'lucide-react'
import { useRef, useState, useTransition } from 'react'

import { upsertVehicleSpec } from '@/actions/specs'
import { FormError } from '@/components/ui/form-error'
import type { VehicleSpec } from '@/types'

const fieldClass = 'field'

const dialogClass =
  'm-auto flex max-h-[92vh] w-[min(94vw,520px)] flex-col overflow-hidden rounded-2xl border border-border  p-0 backdrop:bg-black/40  bg-card'

const formClass = 'flex min-h-0 flex-1 flex-col'

const bodyClass = 'grid flex-1 gap-3 overflow-y-auto px-5 py-4'

const footerClass =
  'flex justify-end gap-2 border-t border-border px-5 py-3 '

const FIELDS: { name: keyof FormValues; label: string; placeholder: string }[] = [
  {
    name: 'engineOilSpec',
    label: 'Oli Mesin',
    placeholder: '10W-30 JASO MB, 0.8 Liter',
  },
  {
    name: 'transmissionOilSpec',
    label: 'Oli Transmisi / Gardan',
    placeholder: '120 ml',
  },
  { name: 'sparkPlugCode', label: 'Busi', placeholder: 'NGK CPR9EA-9' },
  {
    name: 'frontTireSize',
    label: 'Ban Depan',
    placeholder: '90/80-14 Tubeless (29 psi)',
  },
  {
    name: 'rearTireSize',
    label: 'Ban Belakang',
    placeholder: '100/80-14 Tubeless (33 psi)',
  },
  { name: 'batteryType', label: 'Aki', placeholder: 'GTZ6V / YTZ6V (5 Ah)' },
  {
    name: 'coolantCapacity',
    label: 'Coolant',
    placeholder: 'Reservoir 0.16L, Radiator 0.44L',
  },
]

type FormValues = {
  engineOilSpec: string
  transmissionOilSpec: string
  sparkPlugCode: string
  frontTireSize: string
  rearTireSize: string
  batteryType: string
  coolantCapacity: string
  notes: string
}

function toValues(spec: VehicleSpec | null): FormValues {
  return {
    engineOilSpec: spec?.engine_oil_spec ?? '',
    transmissionOilSpec: spec?.transmission_oil_spec ?? '',
    sparkPlugCode: spec?.spark_plug_code ?? '',
    frontTireSize: spec?.front_tire_size ?? '',
    rearTireSize: spec?.rear_tire_size ?? '',
    batteryType: spec?.battery_type ?? '',
    coolantCapacity: spec?.coolant_capacity ?? '',
    notes: spec?.notes ?? '',
  }
}

export function SpecsPanel({
  vehicleId,
  spec,
}: {
  vehicleId: string
  spec: VehicleSpec | null
}) {
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()
  const dialogRef = useRef<HTMLDialogElement>(null)
  const formRef = useRef<HTMLFormElement>(null)

  const values = toValues(spec)
  const filled = FIELDS.filter((field) => values[field.name])

  function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = new FormData(event.currentTarget)
    setError(null)
    startTransition(async () => {
      try {
        const result = await upsertVehicleSpec(vehicleId, formData)
        if (result.ok) {
          dialogRef.current?.close()
          setError(null)
        } else {
          setError(result.error)
        }
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  return (
    <section className="min-w-0">
      <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
        <h2 className="flex min-w-0 flex-wrap items-center gap-1.5 text-base font-semibold break-words uppercase tracking-wide text-muted-foreground">
          <Settings2 className="size-3.5 shrink-0" />
          Spesifikasi Kendaraan
        </h2>
        <button
          type="button"
          onClick={() => {
            setError(null)
            dialogRef.current?.showModal()
          }}
          className="flex min-h-12 max-w-full items-center gap-1.5 rounded-lg border border-border px-3 py-1.5 text-xs font-medium hover:bg-muted"
        >
          <Pencil className="size-3.5 shrink-0" />
          {filled.length > 0 ? 'Edit' : 'Isi Spesifikasi'}
        </button>
      </div>

      {filled.length === 0 ? (
        <p className="rounded-xl border border-dashed border-border p-4 text-center text-base break-words text-muted-foreground sm:p-6">
          Belum ada spesifikasi. Simpan oli, busi, ban, aki, dan coolant yang
          direkomendasikan pabrik.
        </p>
      ) : (
        <dl className="grid grid-cols-1 gap-3 sm:grid-cols-2">
          {filled.map((field) => (
            <div
              key={field.name}
              className="rounded-xl border border-border  p-4  bg-card"
            >
              <dt className="flex items-center gap-1.5 text-xs font-medium uppercase tracking-wide text-muted-foreground">
                <Droplet className="size-3.5" />
                {field.label}
              </dt>
              <dd className="mt-1.5 text-base font-medium">{values[field.name]}</dd>
            </div>
          ))}
        </dl>
      )}

      {spec?.notes ? (
        <p className="mt-3 rounded-lg bg-muted p-3 text-xs text-muted-foreground bg-muted ">
          {spec.notes}
        </p>
      ) : null}

      <dialog ref={dialogRef} className={dialogClass}>
        <div className="px-5 pt-5">
          <h2 className="text-lg font-semibold">Spesifikasi Kendaraan</h2>
          <p className="mt-1 text-base text-muted-foreground">
            Referensi cepat part & ukuran pabrik.
          </p>
        </div>

        <form ref={formRef} onSubmit={submit} className={formClass}>
          <div className={bodyClass}>
            {FIELDS.map((field) => (
              <label key={field.name} className="grid grid-cols-1 gap-1 text-base">
                {field.label}
                <input
                  name={field.name}
                  defaultValue={values[field.name]}
                  maxLength={100}
                  placeholder={field.placeholder}
                  className={fieldClass}
                />
              </label>
            ))}

            <label className="grid grid-cols-1 gap-1 text-base">
              Catatan tambahan
              <textarea
                name="notes"
                rows={3}
                maxLength={2000}
                defaultValue={values.notes}
                placeholder="Torsi baut, tipe part number, dll."
                className={fieldClass}
              />
            </label>

            {error ? (
              <FormError
                message={error}
                onRetry={() => formRef.current?.requestSubmit()}
              />
            ) : null}
          </div>

          <div className={footerClass}>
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
              className="flex items-center gap-2 rounded-xl bg-primary min-h-12 px-4 py-2.5 text-base font-medium text-primary-foreground disabled:opacity-50 "
            >
              {pending ? <Loader2 className="size-4 animate-spin" /> : null}
              Simpan
            </button>
          </div>
        </form>
      </dialog>
    </section>
  )
}
