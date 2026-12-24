'use client'

import { Loader2, Plus, Settings2 } from 'lucide-react'
import { useRef, useState, useTransition } from 'react'

import { createRule, deleteRule, restoreRule, updateRule } from '@/actions/rules'
import { ConfirmDeleteButton } from '@/components/confirm-delete-button'
import { FormError } from '@/components/ui/form-error'
import type { MaintenanceRule, PartStatus } from '@/types'

const fieldClass = 'field'

const dialogClass =
  'm-auto flex max-h-[92vh] w-[min(94vw,520px)] flex-col overflow-hidden rounded-2xl border border-border  p-0 backdrop:bg-black/40  bg-card'

const bodyClass = 'grid flex-1 gap-2 overflow-y-auto px-5 py-4'

const footerClass =
  'flex justify-end border-t border-border px-5 py-3 '

function RuleRow({ vehicleId, part }: { vehicleId: string; part: PartStatus }) {
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()
  const formRef = useRef<HTMLFormElement>(null)

  function save(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = new FormData(event.currentTarget)
    setError(null)
    startTransition(async () => {
      try {
        const result = await updateRule(part.ruleId, vehicleId, formData)
        setError(result.ok ? null : result.error)
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  return (
    <form
      ref={formRef}
      onSubmit={save}
      className="grid grid-cols-[1fr_auto] gap-2 rounded-lg border border-border p-3 "
    >
      <input
        name="partName"
        defaultValue={part.partName}
        maxLength={100}
        required
        className={`${fieldClass} col-span-2`}
      />
      <div className="col-span-2 flex items-end gap-2">
        <label className="grid flex-1 gap-1 text-xs text-muted-foreground">
          Interval (km)
          <input
            name="intervalKm"
            type="text"
            inputMode="numeric"
            defaultValue={part.intervalKm ?? ''}
            placeholder="—"
            className={fieldClass}
          />
        </label>
        <label className="grid flex-1 gap-1 text-xs text-muted-foreground">
          Interval (bulan)
          <input
            name="intervalMonths"
            type="text"
            inputMode="numeric"
            defaultValue={part.intervalMonths ?? ''}
            placeholder="—"
            className={fieldClass}
          />
        </label>
        <button
          type="submit"
          disabled={pending}
          className="rounded-xl bg-primary min-h-12 px-3 py-2.5 text-base font-medium text-primary-foreground disabled:opacity-50 "
        >
          {pending ? <Loader2 className="size-4 animate-spin" /> : 'Simpan'}
        </button>
        <ConfirmDeleteButton
          title="Hapus komponen ini?"
          description={`Komponen “${part.partName}” beserta intervalnya akan dihapus. Riwayat servis tetap aman; kamu bisa mengurungkan lewat tombol Urungkan.`}
          successMessage="Komponen dihapus."
          label={`Hapus ${part.partName}`}
          onConfirm={() => deleteRule(part.ruleId, vehicleId)}
          undo={(data) => restoreRule(vehicleId, data as MaintenanceRule)}
        />
      </div>
      {error ? (
        <div className="col-span-2">
          <FormError
            message={error}
            onRetry={() => formRef.current?.requestSubmit()}
          />
        </div>
      ) : null}
    </form>
  )
}

export function ManageRulesDialog({
  vehicleId,
  parts,
}: {
  vehicleId: string
  parts: PartStatus[]
}) {
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()
  const dialogRef = useRef<HTMLDialogElement>(null)
  const addFormRef = useRef<HTMLFormElement>(null)

  function add(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = new FormData(event.currentTarget)
    setError(null)
    startTransition(async () => {
      try {
        const result = await createRule(vehicleId, formData)
        if (result.ok) {
          addFormRef.current?.reset()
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
    <>
      <button
        type="button"
        onClick={() => {
          setError(null)
          dialogRef.current?.showModal()
        }}
        className="flex min-h-12 max-w-full items-center gap-2 rounded-lg border border-border px-4 py-2 text-base font-medium hover:bg-muted"
      >
        <Settings2 className="size-4 shrink-0" />
        Kelola Komponen
      </button>

      <dialog ref={dialogRef} className={dialogClass}>
        <div className="px-5 pt-5">
          <h2 className="text-lg font-semibold">Kelola Komponen Servis</h2>
          <p className="mt-1 text-base text-muted-foreground">
            Atur interval servis tiap komponen kendaraan ini.
          </p>
        </div>

        <div className={bodyClass}>
          {parts.length === 0 ? (
            <p className="rounded-lg border border-dashed border-border p-4 text-center text-base text-muted-foreground ">
              Belum ada komponen. Tambahkan di bawah.
            </p>
          ) : (
            parts.map((part) => (
              <RuleRow key={part.ruleId} vehicleId={vehicleId} part={part} />
            ))
          )}

          <form
            ref={addFormRef}
            onSubmit={add}
            className="mt-2 grid grid-cols-1 gap-2 rounded-xl border border-border bg-muted p-3  bg-muted"
          >
            <span className="text-base font-medium">Tambah komponen baru</span>
            <input
              name="partName"
              required
              maxLength={100}
              placeholder="Aki, Ban Depan, Gear Set..."
              className={fieldClass}
            />
            <div className="flex gap-2">
              <input
                name="intervalKm"
                type="text"
                inputMode="numeric"
                placeholder="Interval km"
                className={fieldClass}
              />
              <input
                name="intervalMonths"
                type="text"
                inputMode="numeric"
                placeholder="Interval bulan"
                className={fieldClass}
              />
            </div>
            {error ? (
              <FormError
                message={error}
                onRetry={() => addFormRef.current?.requestSubmit()}
              />
            ) : null}
            <button
              type="submit"
              disabled={pending}
              className="flex items-center justify-center gap-2 rounded-xl bg-primary min-h-12 px-4 py-2.5 text-base font-medium text-primary-foreground disabled:opacity-50 "
            >
              {pending ? (
                <Loader2 className="size-4 animate-spin" />
              ) : (
                <Plus className="size-4" />
              )}
              Tambah Komponen
            </button>
          </form>
        </div>

        <div className={footerClass}>
          <button
            type="button"
            onClick={() => dialogRef.current?.close()}
            className="rounded-lg px-4 py-2 text-base hover:bg-muted"
          >
            Tutup
          </button>
        </div>
      </dialog>
    </>
  )
}
