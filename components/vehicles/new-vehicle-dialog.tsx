'use client'

import { Loader2, Plus } from 'lucide-react'
import { useRef, useState, useTransition } from 'react'

import { createVehicle } from '@/actions/vehicles'
import { FormError } from '@/components/ui/form-error'

const fieldClass = 'field'

const dialogClass =
  'm-auto flex max-h-[92vh] w-[min(92vw,420px)] flex-col overflow-hidden rounded-2xl border border-border  p-0 backdrop:bg-black/40  bg-card'

const formClass = 'flex min-h-0 flex-1 flex-col'

const bodyClass = 'grid flex-1 gap-3 overflow-y-auto px-5 py-4'

const footerClass =
  'flex justify-end gap-2 border-t border-border px-5 py-3 '

export function NewVehicleDialog() {
  const [error, setError] = useState<string | null>(null)
  const [vehicleType, setVehicleType] = useState('motorcycle')
  const [transmissionType, setTransmissionType] = useState('matic')
  const [pending, startTransition] = useTransition()
  const dialogRef = useRef<HTMLDialogElement>(null)
  const formRef = useRef<HTMLFormElement>(null)

  function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = new FormData(event.currentTarget)
    setError(null)
    startTransition(async () => {
      try {
        const result = await createVehicle(formData)
        if (result.ok) {
          formRef.current?.reset()
          setVehicleType('motorcycle')
          setTransmissionType('matic')
          setError(null)
          dialogRef.current?.close()
        } else {
          setError(result.error)
        }
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  return (
    <>
      <button
        onClick={() => {
          setError(null)
          dialogRef.current?.showModal()
        }}
        className="flex items-center gap-1 rounded-xl bg-primary min-h-12 px-4 py-2.5 text-base font-medium text-primary-foreground hover:opacity-90 "
      >
        <Plus className="size-4" />
        Tambah Kendaraan
      </button>

      <dialog ref={dialogRef} className={dialogClass}>
        <h2 className="px-5 pt-5 text-lg font-semibold">Tambah Kendaraan Baru</h2>

        <form ref={formRef} onSubmit={submit} className={formClass}>
          <div className={bodyClass}>
          <label className="grid grid-cols-1 gap-1 text-base">
            Nama kendaraan
            <input
              name="name"
              required
              maxLength={100}
              placeholder="Vario Hitam"
              className={fieldClass}
            />
          </label>

          <label className="grid grid-cols-1 gap-1 text-base">
            Nomor polisi
            <input
              name="license_plate"
              required
              maxLength={20}
              placeholder="AB 1234 XY"
              className={fieldClass}
            />
          </label>

          <div className="grid grid-cols-2 gap-3">
            <label className="grid grid-cols-1 gap-1 text-base">
              Jenis
              <select
                name="vehicle_type"
                value={vehicleType}
                onChange={(event) => setVehicleType(event.target.value)}
                className={fieldClass}
              >
                <option value="motorcycle">Motor</option>
                <option value="car">Mobil</option>
              </select>
            </label>

            <label className="grid grid-cols-1 gap-1 text-base">
              Tahun
              <input
                name="manufacture_year"
                type="number"
                inputMode="numeric"
                min={1900}
                max={2100}
                placeholder="2022"
                className={fieldClass}
              />
            </label>
          </div>

          <fieldset className="grid grid-cols-1 gap-2">
            <legend className="text-base">Transmisi</legend>
            <div className="grid grid-cols-2 gap-3">
              <label className="flex cursor-pointer items-center gap-2 rounded-lg border border-border px-3 py-2 text-base has-[:checked]:border-border has-[:checked]:bg-muted  ">
                <input
                  type="radio"
                  name="transmission_type"
                  value="matic"
                  checked={transmissionType === 'matic'}
                  onChange={() => setTransmissionType('matic')}
                  className="size-4"
                />
                {vehicleType === 'motorcycle' ? 'Matic (CVT)' : 'Matic'}
              </label>
              <label className="flex cursor-pointer items-center gap-2 rounded-lg border border-border px-3 py-2 text-base has-[:checked]:border-border has-[:checked]:bg-muted  ">
                <input
                  type="radio"
                  name="transmission_type"
                  value="manual"
                  checked={transmissionType === 'manual'}
                  onChange={() => setTransmissionType('manual')}
                  className="size-4"
                />
                {vehicleType === 'motorcycle' ? 'Bebek / Manual (Gigi)' : 'Manual'}
              </label>
            </div>
          </fieldset>

          <label className="grid grid-cols-1 gap-1 text-base">
            Odometer awal (km)
            <input
              name="current_odometer"
              type="text"
              inputMode="numeric"
              defaultValue={0}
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
    </>
  )
}
