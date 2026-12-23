'use client'

import { CheckCircle2, Loader2, Plus, RotateCcw, Trash2 } from 'lucide-react'
import { useState, useTransition } from 'react'

import {
  createComplaint,
  deleteComplaint,
  setComplaintResolved,
} from '@/actions/complaints'
import { Badge } from '@/components/ui/badge'
import { categoryLabel, severityMeta, SYMPTOM_CATEGORIES } from '@/lib/checklist'
import type { VehicleComplaint } from '@/types'

const fieldClass = 'field'

export function ComplaintsPanel({
  vehicleId,
  complaints,
}: {
  vehicleId: string
  complaints: VehicleComplaint[]
}) {
  const [adding, setAdding] = useState(false)

  return (
    <section>
      <div className="mb-3 flex items-center justify-between">
        <h2 className="text-base font-semibold uppercase tracking-wide text-muted-foreground">
          Keluhan Kendaraan
        </h2>
        {!adding ? (
          <button
            type="button"
            onClick={() => setAdding(true)}
            className="flex items-center gap-1.5 rounded-lg border border-border px-3 py-1.5 text-xs font-medium hover:bg-muted"
          >
            <Plus className="size-3.5" />
            Catat Keluhan
          </button>
        ) : null}
      </div>

      <div className="grid grid-cols-1 gap-3">
        {adding ? (
          <AddComplaintForm
            vehicleId={vehicleId}
            onDone={() => setAdding(false)}
          />
        ) : null}

        {complaints.length === 0 && !adding ? (
          <p className="rounded-xl border border-dashed border-border p-6 text-center text-base text-muted-foreground ">
            Tidak ada keluhan aktif. Catat bunyi atau gejala agar tidak lupa saat
            ke bengkel.
          </p>
        ) : null}

        {complaints.map((complaint) => (
          <ComplaintCard
            key={complaint.id}
            vehicleId={vehicleId}
            complaint={complaint}
          />
        ))}
      </div>
    </section>
  )
}

function AddComplaintForm({
  vehicleId,
  onDone,
}: {
  vehicleId: string
  onDone: () => void
}) {
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()

  function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = new FormData(event.currentTarget)
    startTransition(async () => {
      const result = await createComplaint(vehicleId, formData)
      if (result.ok) onDone()
      else setError(result.error)
    })
  }

  return (
    <form
      onSubmit={submit}
      className="grid grid-cols-1 gap-3 rounded-xl border border-border  p-4  bg-card"
    >
      <label className="grid grid-cols-1 gap-1 text-base">
        Keluhan / gejala
        <input
          name="title"
          required
          maxLength={150}
          autoFocus
          placeholder="CVT getar/gredek saat rpm rendah"
          className={fieldClass}
        />
      </label>

      <div className="grid grid-cols-2 gap-3">
        <label className="grid grid-cols-1 gap-1 text-base">
          Kategori
          <select name="symptomCategory" defaultValue="other" className={fieldClass}>
            {SYMPTOM_CATEGORIES.map((category) => (
              <option key={category.value} value={category.value}>
                {category.label}
              </option>
            ))}
          </select>
        </label>
        <label className="grid grid-cols-1 gap-1 text-base">
          Tingkat
          <select name="severity" defaultValue="medium" className={fieldClass}>
            <option value="low">Rendah</option>
            <option value="medium">Sedang</option>
            <option value="high">Tinggi</option>
          </select>
        </label>
      </div>

      {error ? <p className="text-base text-overdue">{error}</p> : null}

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

function ComplaintCard({
  vehicleId,
  complaint,
}: {
  vehicleId: string
  complaint: VehicleComplaint
}) {
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()
  const severity = severityMeta(complaint.severity)
  const resolved = Boolean(complaint.is_resolved)

  function toggle() {
    startTransition(async () => {
      const result = await setComplaintResolved(complaint.id, vehicleId, !resolved)
      if (!result.ok) setError(result.error)
    })
  }

  function remove() {
    startTransition(async () => {
      const result = await deleteComplaint(complaint.id, vehicleId)
      if (!result.ok) setError(result.error)
    })
  }

  return (
    <div className="rounded-xl border border-border  p-4  bg-card">
      <div className="flex items-start justify-between gap-3">
        <div className="min-w-0">
          <p className={`font-medium ${resolved ? 'text-muted-foreground line-through' : ''}`}>
            {complaint.title}
          </p>
          <div className="mt-1 flex flex-wrap items-center gap-1.5">
            <Badge className="rounded bg-muted px-1.5 text-[10px] font-medium tracking-wide text-muted-foreground uppercase bg-muted">
              {categoryLabel(complaint.symptom_category)}
            </Badge>
            {!resolved ? (
              <Badge className={`${severity.badge}`}>{severity.label}</Badge>
            ) : null}
            {resolved ? (
              <Badge className="bg-safe/15 text-safe">
                Selesai
              </Badge>
            ) : null}
          </div>
        </div>

        <div className="flex shrink-0 gap-1">
          <button
            type="button"
            onClick={toggle}
            disabled={pending}
            title={resolved ? 'Tandai belum selesai' : 'Tandai selesai'}
            className="rounded-lg border border-border p-1.5 text-muted-foreground hover:bg-muted disabled:opacity-50  hover:bg-muted"
          >
            {resolved ? (
              <RotateCcw className="size-3.5" />
            ) : (
              <CheckCircle2 className="size-3.5" />
            )}
          </button>
          <button
            type="button"
            onClick={remove}
            disabled={pending}
            aria-label="Hapus keluhan"
            className="rounded-lg border border-border p-1.5 text-muted-foreground hover:bg-muted disabled:opacity-50  hover:bg-muted"
          >
            <Trash2 className="size-3.5" />
          </button>
        </div>
      </div>

      {error ? <p className="mt-2 text-xs text-overdue">{error}</p> : null}
    </div>
  )
}
