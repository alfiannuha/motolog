'use client'

import { CheckCircle2, Loader2, Plus, RotateCcw } from 'lucide-react'
import { useRef, useState, useTransition } from 'react'

import {
  createComplaint,
  deleteComplaint,
  restoreComplaint,
  setComplaintResolved,
} from '@/actions/complaints'
import { ConfirmDeleteButton } from '@/components/confirm-delete-button'
import { Badge } from '@/components/ui/badge'
import { FormError } from '@/components/ui/form-error'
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
      <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
        <h2 className="text-base font-semibold uppercase tracking-wide text-muted-foreground">
          Keluhan Kendaraan
        </h2>
        {!adding ? (
          <button
            type="button"
            onClick={() => setAdding(true)}
            className="inline-flex min-h-12 items-center gap-1.5 rounded-lg border border-border px-3 py-1.5 text-xs font-medium hover:bg-muted"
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
  const formRef = useRef<HTMLFormElement>(null)

  function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = new FormData(event.currentTarget)
    setError(null)
    startTransition(async () => {
      try {
        const result = await createComplaint(vehicleId, formData)
        if (result.ok) onDone()
        else setError(result.error)
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  return (
    <form
      ref={formRef}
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
    setError(null)
    startTransition(async () => {
      try {
        const result = await setComplaintResolved(complaint.id, vehicleId, !resolved)
        if (!result.ok) setError(result.error)
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  return (
    <div className="rounded-xl border border-border  p-4  bg-card">
      <div className="flex flex-wrap items-start justify-between gap-3">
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
              <Badge className="bg-safe/10 text-safe">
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
          <ConfirmDeleteButton
            title="Hapus keluhan ini?"
            description={`Keluhan “${complaint.title}” akan dihapus. Kamu bisa mengurungkannya lewat tombol Urungkan.`}
            successMessage="Keluhan dihapus."
            label="Hapus keluhan"
            onConfirm={() => deleteComplaint(complaint.id, vehicleId)}
            undo={(data) => restoreComplaint(vehicleId, data as VehicleComplaint)}
          />
        </div>
      </div>

      {error ? <p className="mt-2 text-xs text-overdue">{error}</p> : null}
    </div>
  )
}
