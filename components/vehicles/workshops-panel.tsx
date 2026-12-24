'use client'

import { Loader2, MapPin, Phone, Plus, Star, Wrench } from 'lucide-react'
import { useRef, useState, useTransition } from 'react'

import {
  createWorkshop,
  deleteWorkshop,
  restoreWorkshop,
  updateWorkshop,
} from '@/actions/workshops'
import { ConfirmDeleteButton } from '@/components/confirm-delete-button'
import { FormError } from '@/components/ui/form-error'
import type { TrustedWorkshop } from '@/types'

const fieldClass = 'field'

function Stars({ rating }: { rating: number }) {
  return (
    <span
      className="flex items-center gap-0.5"
      role="img"
      aria-label={`Rating ${rating} dari 5`}
    >
      {Array.from({ length: 5 }, (_, index) => (
        <Star
          key={index}
          className={`size-3.5 ${
            index < rating
              ? 'fill-amber-400 text-amber-400'
              : 'text-foreground '
          }`}
        />
      ))}
    </span>
  )
}

function WorkshopForm({
  vehicleId,
  workshop,
  onDone,
}: {
  vehicleId: string
  workshop?: TrustedWorkshop
  onDone: () => void
}) {
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()
  const formRef = useRef<HTMLFormElement>(null)

  function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = new FormData(event.currentTarget)
    setError(null)
    startTransition(async () => {
      try {
        const result = workshop
          ? await updateWorkshop(workshop.id, vehicleId, formData)
          : await createWorkshop(vehicleId, formData)
        if (result.ok) onDone()
        else setError(result.error)
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  return (
    <form ref={formRef} onSubmit={submit} className="grid grid-cols-1 gap-3">
      <label className="grid grid-cols-1 gap-1 text-base">
        Nama bengkel
        <input
          name="name"
          required
          maxLength={150}
          defaultValue={workshop?.name ?? ''}
          placeholder="AHASS Jaya Motor"
          className={fieldClass}
        />
      </label>

      <label className="grid grid-cols-1 gap-1 text-base">
        Spesialisasi
        <input
          name="specialty"
          maxLength={100}
          defaultValue={workshop?.specialty ?? ''}
          placeholder="Spesialis CVT, Bubut / Shock"
          className={fieldClass}
        />
      </label>

      <label className="grid grid-cols-1 gap-1 text-base">
        Alamat / link Maps
        <input
          name="addressOrMapsUrl"
          defaultValue={workshop?.address_or_maps_url ?? ''}
          placeholder="Jl. Raya No. 1 / https://maps.app.goo.gl/..."
          className={fieldClass}
        />
      </label>

      <div className="grid grid-cols-2 gap-3">
        <label className="grid grid-cols-1 gap-1 text-base">
          Telepon
          <input
            name="phoneNumber"
            maxLength={30}
            defaultValue={workshop?.phone_number ?? ''}
            placeholder="0812xxxx"
            className={fieldClass}
          />
        </label>
        <label className="grid grid-cols-1 gap-1 text-base">
          Rating (1-5)
          <input
            name="rating"
            type="number"
            inputMode="numeric"
            min={1}
            max={5}
            defaultValue={workshop?.rating ?? 5}
            className={fieldClass}
          />
        </label>
      </div>

      <label className="grid grid-cols-1 gap-1 text-base">
        Catatan
        <textarea
          name="notes"
          rows={2}
          maxLength={2000}
          defaultValue={workshop?.notes ?? ''}
          placeholder="Mekanik andalan: Mas Danang"
          className={fieldClass}
        />
      </label>

      {error ? (
        <FormError
          message={error}
          onRetry={() => formRef.current?.requestSubmit()}
        />
      ) : null}

      <div className="flex justify-end gap-2">
        <button
          type="button"
          onClick={onDone}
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
  )
}

function WorkshopCard({
  workshop,
  vehicleId,
}: {
  workshop: TrustedWorkshop
  vehicleId: string
}) {
  const [editing, setEditing] = useState(false)

  if (editing) {
    return (
      <li className="rounded-xl border border-border  p-4  bg-card">
        <WorkshopForm
          vehicleId={vehicleId}
          workshop={workshop}
          onDone={() => setEditing(false)}
        />
      </li>
    )
  }

  const mapsUrl = workshop.address_or_maps_url

  return (
    <li className="rounded-xl border border-border  p-4  bg-card">
      <div className="flex flex-wrap items-start justify-between gap-3">
        <div className="min-w-0">
          <p className="flex flex-wrap items-center gap-2 font-medium">
            <Wrench className="size-4 text-muted-foreground" />
            {workshop.name}
          </p>
          {workshop.specialty ? (
            <p className="mt-0.5 text-xs text-muted-foreground">{workshop.specialty}</p>
          ) : null}
          <div className="mt-1.5">
            <Stars rating={workshop.rating ?? 5} />
          </div>
        </div>
        <div className="flex shrink-0 gap-1">
          <button
            type="button"
            onClick={() => setEditing(true)}
            className="inline-flex min-h-12 min-w-12 items-center justify-center rounded-lg border border-border px-2 py-1 text-xs hover:bg-muted"
          >
            Edit
          </button>
          <ConfirmDeleteButton
            title="Hapus bengkel ini?"
            description={`Bengkel “${workshop.name}” akan dihapus. Kamu bisa mengurungkannya lewat tombol Urungkan.`}
            successMessage="Bengkel dihapus."
            label={`Hapus ${workshop.name}`}
            onConfirm={() => deleteWorkshop(workshop.id, vehicleId)}
            undo={(data) => restoreWorkshop(vehicleId, data as TrustedWorkshop)}
          />
        </div>
      </div>

      <div className="mt-2 grid grid-cols-1 gap-1 text-xs text-muted-foreground">
        {mapsUrl ? (
          <a
            href={mapsUrl.startsWith('http') ? mapsUrl : undefined}
            target="_blank"
            rel="noopener noreferrer"
            className="flex min-h-12 items-center gap-1.5 hover:text-foreground dark:hover:text-white"
          >
            <MapPin className="size-3.5 shrink-0" />
            <span className="min-w-0 break-all">{mapsUrl}</span>
          </a>
        ) : null}
        {workshop.phone_number ? (
          <a
            href={`tel:${workshop.phone_number}`}
            className="flex min-h-12 items-center gap-1.5 hover:text-foreground dark:hover:text-white"
          >
            <Phone className="size-3.5 shrink-0" />
            {workshop.phone_number}
          </a>
        ) : null}
        {workshop.notes ? <p>{workshop.notes}</p> : null}
      </div>
    </li>
  )
}

export function WorkshopsPanel({
  vehicleId,
  workshops,
}: {
  vehicleId: string
  workshops: TrustedWorkshop[]
}) {
  const [adding, setAdding] = useState(false)

  return (
    <section className="min-w-0">
      <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
        <h2 className="text-base font-semibold uppercase tracking-wide text-muted-foreground">
          Bengkel Langganan
        </h2>
        {!adding ? (
          <button
            type="button"
            onClick={() => setAdding(true)}
            className="flex min-h-12 items-center gap-1.5 rounded-lg border border-border px-3 py-1.5 text-xs font-medium hover:bg-muted"
          >
            <Plus className="size-3.5" />
            Tambah
          </button>
        ) : null}
      </div>

      <ul className="grid grid-cols-1 gap-3">
        {adding ? (
          <li className="rounded-xl border border-border  p-4  bg-card">
            <WorkshopForm vehicleId={vehicleId} onDone={() => setAdding(false)} />
          </li>
        ) : null}

        {workshops.length === 0 && !adding ? (
          <li className="rounded-xl border border-dashed border-border p-6 text-center text-base text-muted-foreground ">
            Belum ada bengkel langganan. Simpan bengkel favoritmu.
          </li>
        ) : null}

        {workshops.map((workshop) => (
          <WorkshopCard
            key={workshop.id}
            workshop={workshop}
            vehicleId={vehicleId}
          />
        ))}
      </ul>
    </section>
  )
}
