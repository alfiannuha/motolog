'use client'

import { ChevronDown, FileText, Image as ImageIcon, Loader2, Pencil, Plus, Trash2, Wrench } from 'lucide-react'
import { useRef, useState, useTransition } from 'react'

import {
  deleteMaintenanceLog,
  restoreMaintenanceLog,
  updateMaintenanceLog,
} from '@/actions/maintenance'
import type { MaintenanceLogSnapshot } from '@/actions/maintenance'
import { ConfirmDeleteButton } from '@/components/confirm-delete-button'
import { Badge } from '@/components/ui/badge'
import { FormError } from '@/components/ui/form-error'
import { useToast } from '@/components/ui/toast'
import {
  HISTORY_PAGE_SIZE,
  filterHistory,
  historyYears,
  paginateHistory,
} from '@/lib/history'
import { compressImage } from '@/lib/receipt'
import { formatDate, formatKm, formatRupiah, parseAmountToNumber } from '@/lib/utils'
import type { MaintenanceLogWithItems, PartStatus } from '@/types'

const fieldClass = 'field'

const dialogClass =
  'm-auto flex max-h-[92vh] w-[min(94vw,520px)] flex-col overflow-hidden rounded-2xl border border-border  p-0 backdrop:bg-black/40  bg-card'

const formClass = 'flex min-h-0 flex-1 flex-col'

const bodyClass = 'grid flex-1 gap-4 overflow-y-auto px-5 py-4'

const footerClass =
  'flex items-center justify-between gap-2 border-t border-border px-5 py-3 '

const buttonClass =
  'flex items-center gap-2 rounded-xl bg-primary min-h-12 px-4 py-2.5 text-base font-medium text-primary-foreground disabled:opacity-50 '

type DraftItem = {
  key: number
  ruleId: string
  itemName: string
  itemType: 'part' | 'service_fee'
  cost: string
}

type HistoryFilter = 'all' | 'part' | 'service_fee'

const FILTERS: { key: HistoryFilter; label: string }[] = [
  { key: 'all', label: 'Semua' },
  { key: 'part', label: 'Part' },
  { key: 'service_fee', label: 'Jasa' },
]

let uid = 0
const newItem = (): DraftItem => ({
  key: uid++,
  ruleId: '',
  itemName: '',
  itemType: 'part',
  cost: '',
})

function itemsFromLog(log: MaintenanceLogWithItems): DraftItem[] {
  return log.maintenance_log_items.map((item) => ({
    key: uid++,
    ruleId: item.rule_id ?? '',
    itemName: item.item_name,
    itemType: item.item_type,
    cost: String(item.cost),
  }))
}

function monthLabel(date: string): string {
  return new Date(`${date.slice(0, 10)}T00:00:00`).toLocaleDateString('id-ID', {
    month: 'long',
    year: 'numeric',
  })
}

export function ServiceHistory({
  vehicleId,
  logs,
  parts,
  withFilters = false,
}: {
  vehicleId: string
  logs: MaintenanceLogWithItems[]
  parts: PartStatus[]
  withFilters?: boolean
}) {
  const [preview, setPreview] = useState<string | null>(null)
  const [filter, setFilter] = useState<HistoryFilter>('all')
  const [year, setYear] = useState<number | 'all'>('all')
  const [visibleCount, setVisibleCount] = useState(HISTORY_PAGE_SIZE)
  const previewRef = useRef<HTMLDialogElement>(null)

  function openPreview(url: string) {
    setPreview(url)
    previewRef.current?.showModal()
  }

  if (logs.length === 0) {
    return (
      <div className="flex flex-col items-center gap-2 rounded-2xl border border-dashed border-border py-12 text-center">
        <Wrench className="size-9 text-muted-foreground" aria-hidden="true" />
        <p className="font-medium">Belum ada riwayat servis</p>
        <p className="text-base text-muted-foreground">Catat servis pertama kendaraan ini.</p>
      </div>
    )
  }

  const years = historyYears(logs)
  const filtered = filterHistory(logs, { type: filter, year })
  const { visible, remaining } = paginateHistory(filtered, visibleCount)

  const groups: { label: string; logs: MaintenanceLogWithItems[] }[] = []
  for (const log of visible) {
    const label = monthLabel(log.service_date)
    const current = groups[groups.length - 1]
    if (current && current.label === label) current.logs.push(log)
    else groups.push({ label, logs: [log] })
  }

  return (
    <>
      {withFilters ? (
        <div className="mb-4 grid grid-cols-1 gap-2 sm:grid-cols-[1fr_auto] sm:items-center">
          <div
            role="group"
            aria-label="Filter jenis riwayat"
            className="flex flex-wrap gap-2"
          >
            {FILTERS.map((item) => {
              const active = filter === item.key
              return (
                <button
                  key={item.key}
                  type="button"
                  aria-pressed={active}
                  onClick={() => {
                    setFilter(item.key)
                    setVisibleCount(HISTORY_PAGE_SIZE)
                  }}
                  className={`min-h-12 rounded-xl border px-4 py-2 text-base font-medium transition-colors duration-150 ${
                    active
                      ? 'border-primary bg-primary/15 text-foreground'
                      : 'border-border bg-card text-muted-foreground hover:bg-muted hover:text-foreground'
                  }`}
                >
                  {item.label}
                </button>
              )
            })}
          </div>
          <label className="flex items-center gap-2 text-base text-muted-foreground">
            <span className="sr-only">Filter tahun riwayat</span>
            <select
              aria-label="Filter tahun riwayat"
              value={year}
              onChange={(event) => {
                const next = event.target.value
                setYear(next === 'all' ? 'all' : Number(next))
                setVisibleCount(HISTORY_PAGE_SIZE)
              }}
              className="field w-auto px-3"
            >
              <option value="all">Semua tahun</option>
              {years.map((item) => (
                <option key={item} value={item}>
                  {item}
                </option>
              ))}
            </select>
          </label>
        </div>
      ) : null}

      {filtered.length === 0 ? (
        <p className="rounded-2xl border border-dashed border-border px-4 py-8 text-center text-base text-muted-foreground">
          Tidak ada catatan untuk filter ini.
        </p>
      ) : (
        <div className="grid grid-cols-1 gap-5">
          {groups.map((group) => (
            <section key={group.label}>
              <h3 className="mb-2 text-xs font-semibold tracking-wide text-muted-foreground uppercase">
                {group.label}
              </h3>
              <ul className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                {group.logs.map((log) => (
                  <li key={log.id}>
                    <details className="group overflow-hidden rounded-2xl border border-border bg-card">
                      <summary className="flex cursor-pointer list-none items-center justify-between gap-3 p-4">
                        <div className="min-w-0">
                          <p className="text-base font-medium">{formatDate(log.service_date)}</p>
                          <p className="text-base text-muted-foreground">
                            {log.workshop_name ?? 'Mandiri'} · {formatKm(log.odometer)}
                          </p>
                        </div>
                        <div className="flex shrink-0 items-center gap-2 text-right">
                          <p className="text-base font-semibold">{formatRupiah(log.total_cost)}</p>
                          <ChevronDown
                            className="size-4 text-muted-foreground transition group-open:rotate-180"
                            aria-hidden="true"
                          />
                        </div>
                      </summary>

                      <div className="grid grid-cols-1 gap-3 border-t border-border p-4">
                        <ul className="grid grid-cols-1 gap-1.5">
                          {log.maintenance_log_items.map((item) => (
                            <li
                              key={item.id}
                              className="flex items-center justify-between gap-3 text-base"
                            >
                              <span className="flex min-w-0 flex-1 flex-wrap items-center gap-2">
                                <Badge className="rounded bg-muted px-1.5 text-[10px] font-medium tracking-wide text-muted-foreground uppercase">
                                  {item.item_type === 'part' ? 'Part' : 'Jasa'}
                                </Badge>
                                <span className="min-w-0 break-words">{item.item_name}</span>
                              </span>
                              <span className="shrink-0 text-muted-foreground">
                                {formatRupiah(item.cost)}
                              </span>
                            </li>
                          ))}
                        </ul>

                        {log.notes ? (
                          <p className="rounded-lg bg-muted p-2 text-base text-muted-foreground">
                            {log.notes}
                          </p>
                        ) : null}

                        <div className="flex flex-wrap items-center gap-2">
                          {log.receipt_image_url ? (
                            <button
                              type="button"
                              onClick={() => openPreview(log.receipt_image_url!)}
                              className="flex min-h-12 w-fit items-center gap-1.5 rounded-xl border border-border px-3 py-1.5 text-base font-medium hover:bg-muted"
                            >
                              <FileText className="size-4" aria-hidden="true" />
                              Lihat nota
                            </button>
                          ) : null}
                          <ServiceRowActions vehicleId={vehicleId} log={log} parts={parts} />
                        </div>
                      </div>
                    </details>
                  </li>
                ))}
              </ul>
            </section>
          ))}
          {remaining > 0 ? (
            <button
              type="button"
              onClick={() => setVisibleCount((count) => count + HISTORY_PAGE_SIZE)}
              className="mx-auto min-h-12 rounded-xl border border-border px-4 py-2 text-base font-medium hover:bg-muted"
            >
              Muat {Math.min(remaining, HISTORY_PAGE_SIZE)} catatan lagi ({remaining} tersisa)
            </button>
          ) : null}
        </div>
      )}

      <dialog
        ref={previewRef}
        onClose={() => setPreview(null)}
        className="m-auto w-[min(94vw,640px)] rounded-2xl border border-border p-4 backdrop:bg-black/60 bg-card"
      >
        <div className="mb-2 flex items-center gap-2 text-base font-medium">
          <ImageIcon className="size-4" aria-hidden="true" />
          Nota Servis
        </div>
        {preview ? (
          // eslint-disable-next-line @next/next/no-img-element
          <img
            src={preview}
            alt="Nota servis"
            className="max-h-[70vh] w-full rounded-lg object-contain"
          />
        ) : null}
        <div className="mt-3 flex justify-end">
          <button
            type="button"
            onClick={() => previewRef.current?.close()}
            className="min-h-12 rounded-xl bg-primary px-4 py-2.5 text-base font-medium text-primary-foreground"
          >
            Tutup
          </button>
        </div>
      </dialog>
    </>
  )
}

function ServiceRowActions({
  vehicleId,
  log,
  parts,
}: {
  vehicleId: string
  log: MaintenanceLogWithItems
  parts: PartStatus[]
}) {
  const toast = useToast()
  const dialogRef = useRef<HTMLDialogElement>(null)
  const formRef = useRef<HTMLFormElement>(null)
  const [items, setItems] = useState<DraftItem[]>(() => itemsFromLog(log))
  const [receiptFile, setReceiptFile] = useState<File | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [confirm, setConfirm] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()

  const total = items.reduce((sum, item) => sum + (parseAmountToNumber(item.cost) || 0), 0)

  function openEdit() {
    setItems(itemsFromLog(log))
    setReceiptFile(null)
    setError(null)
    setConfirm(null)
    // The dialog stays mounted, so uncontrolled inputs keep whatever was typed
    // last time. reset() reverts them to the current log values.
    formRef.current?.reset()
    dialogRef.current?.showModal()
  }

  function patchItem(key: number, patch: Partial<DraftItem>) {
    setConfirm(null)
    setItems((current) =>
      current.map((item) => (item.key === key ? { ...item, ...patch } : item)),
    )
  }

  function selectRule(key: number, ruleId: string) {
    const part = parts.find((candidate) => candidate.ruleId === ruleId)
    patchItem(key, {
      ruleId,
      ...(part ? { itemName: part.partName, itemType: 'part' as const } : {}),
    })
  }

  function buildPayload(form: HTMLFormElement, confirmSpike: boolean) {
    const filled = items.filter(
      (item) => item.itemName.trim() !== '' || parseAmountToNumber(item.cost) > 0,
    )
    if (filled.length === 0) {
      setError('Tambahkan minimal satu item pekerjaan')
      return null
    }
    const formData = new FormData(form)
    if (receiptFile) formData.set('receiptFile', receiptFile)
    if (confirmSpike) formData.set('confirmSpike', 'true')
    formData.set(
      'items',
      JSON.stringify(
        filled.map((item) => ({
          itemName: item.itemName.trim(),
          itemType: item.itemType,
          cost: parseAmountToNumber(item.cost) || 0,
          ruleId: item.ruleId || null,
        })),
      ),
    )
    formData.set('totalCost', String(total))
    return formData
  }

  function save(formData: FormData) {
    setError(null)
    startTransition(async () => {
      try {
        const result = await updateMaintenanceLog(log.id, vehicleId, formData)
        if (result.ok) {
          toast({ message: 'Servis diperbarui.' })
          dialogRef.current?.close()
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

  function submit(event: React.FormEvent<HTMLFormElement>) {
    event.preventDefault()
    const formData = buildPayload(event.currentTarget, false)
    if (formData) save(formData)
  }

  function confirmSubmit() {
    if (!formRef.current) return
    const formData = buildPayload(formRef.current, true)
    if (formData) save(formData)
  }

  return (
    <div className="flex items-center gap-1">
      <button
        type="button"
        onClick={openEdit}
        aria-label="Edit catatan servis"
        title="Edit"
        className="grid min-h-12 min-w-12 place-items-center rounded-xl border border-border text-muted-foreground hover:bg-muted"
      >
        <Pencil className="size-4" aria-hidden="true" />
      </button>

      <ConfirmDeleteButton
        title="Hapus catatan servis ini?"
        description={`Servis ${formatDate(log.service_date)} sebesar ${formatRupiah(log.total_cost)} akan dihapus. Kamu bisa mengurungkannya lewat tombol Urungkan.`}
        successMessage="Catatan servis dihapus."
        onConfirm={() => deleteMaintenanceLog(log.id, vehicleId)}
        undo={(data) => restoreMaintenanceLog(vehicleId, data as MaintenanceLogSnapshot)}
      />

      <dialog
        ref={dialogRef}
        onClose={() => {
          setError(null)
          setConfirm(null)
        }}
        className={dialogClass}
      >
        <h2 className="px-5 pt-5 text-lg font-semibold">Edit Servis</h2>

        <form ref={formRef} onSubmit={submit} className={formClass}>
          <div className={bodyClass}>
            <div className="grid grid-cols-2 gap-3">
              <label className="grid grid-cols-1 gap-1 text-base">
                Tanggal
                <input
                  name="serviceDate"
                  type="date"
                  required
                  defaultValue={log.service_date}
                  className={fieldClass}
                />
              </label>
              <label className="grid grid-cols-1 gap-1 text-base">
                Odometer (km)
                <input
                  name="odometer"
                  type="text"
                  inputMode="numeric"
                  required
                  defaultValue={log.odometer}
                  className={fieldClass}
                />
              </label>
            </div>

            <label className="grid grid-cols-1 gap-1 text-base">
              Nama bengkel (opsional)
              <input
                name="workshopName"
                maxLength={150}
                defaultValue={log.workshop_name ?? ''}
                placeholder="Mandiri / Bengkel Jaya"
                className={fieldClass}
              />
            </label>

            <div className="grid grid-cols-1 gap-2">
              <div className="flex items-center justify-between">
                <span className="text-base font-medium">Item pekerjaan</span>
                <button
                  type="button"
                  onClick={() => setItems((current) => [...current, newItem()])}
                  className="flex min-h-10 items-center gap-1 rounded-xl border border-border px-3 py-1.5 text-sm font-medium hover:bg-muted"
                >
                  <Plus className="size-4" />
                  Tambah
                </button>
              </div>

              {items.map((item) => (
                <div
                  key={item.key}
                  className="grid grid-cols-1 gap-2 rounded-lg border border-border p-3"
                >
                  <select
                    value={item.ruleId}
                    onChange={(event) => selectRule(item.key, event.target.value)}
                    className={fieldClass}
                  >
                    <option value="">Tanpa komponen</option>
                    {parts.map((part) => (
                      <option key={part.ruleId} value={part.ruleId}>
                        {part.partName}
                      </option>
                    ))}
                  </select>

                  <input
                    value={item.itemName}
                    onChange={(event) =>
                      patchItem(item.key, { itemName: event.target.value })
                    }
                    placeholder="Nama item / jasa"
                    maxLength={100}
                    className={fieldClass}
                  />

                  <div className="flex gap-2">
                    <select
                      value={item.itemType}
                      onChange={(event) =>
                        patchItem(item.key, {
                          itemType: event.target.value as DraftItem['itemType'],
                        })
                      }
                      className="field w-28 flex-none px-2"
                    >
                      <option value="part">Part</option>
                      <option value="service_fee">Jasa</option>
                    </select>
                    <input
                      value={item.cost}
                      onChange={(event) =>
                        patchItem(item.key, { cost: event.target.value })
                      }
                      type="text"
                      inputMode="decimal"
                      placeholder="Biaya"
                      className={`${fieldClass} flex-1`}
                    />
                    <button
                      type="button"
                      onClick={() =>
                        setItems((current) => {
                          const next = current.filter((row) => row.key !== item.key)
                          return next.length > 0 ? next : [newItem()]
                        })
                      }
                      aria-label="Hapus item"
                      className="grid min-h-12 min-w-12 place-items-center rounded-lg border border-border text-muted-foreground hover:bg-muted"
                    >
                      <Trash2 className="size-4" />
                    </button>
                  </div>
                </div>
              ))}
            </div>

            <label className="grid grid-cols-1 gap-1 text-base">
              Ganti foto nota (opsional, maks 5 MB)
              <input
                name="receiptFile"
                type="file"
                accept="image/jpeg,image/png,image/webp"
                onChange={(event) => {
                  const file = event.target.files?.[0] ?? null
                  if (!file) {
                    setReceiptFile(null)
                    return
                  }
                  void compressImage(file)
                    .then((compressed) => {
                      setReceiptFile(compressed)
                      setError(null)
                    })
                    .catch(() => {
                      setReceiptFile(null)
                      setError(
                        'Foto gagal diproses. Catatan tetap bisa disimpan tanpa foto.',
                      )
                    })
                }}
                className="w-full text-base file:mr-3 file:rounded-lg file:border-0 file:bg-muted file:px-3 file:py-2 file:text-base"
              />
              {log.receipt_image_url && !receiptFile ? (
                <span className="text-xs text-muted-foreground">
                  Nota lama tetap dipakai jika tidak diganti.
                </span>
              ) : null}
            </label>

            <label className="grid grid-cols-1 gap-1 text-base">
              Catatan (opsional)
              <textarea
                name="notes"
                rows={2}
                maxLength={2000}
                defaultValue={log.notes ?? ''}
                className={fieldClass}
              />
            </label>

            {confirm ? (
              <p className="rounded-xl bg-due/15 px-3 py-2 text-base text-due">{confirm}</p>
            ) : null}
            {error ? (
              <FormError
                message={error}
                onRetry={() => formRef.current?.requestSubmit()}
              />
            ) : null}
          </div>

          <div className={footerClass}>
            <span className="text-base text-muted-foreground">
              Total{' '}
              <span className="ml-1 text-lg font-semibold text-foreground">
                {formatRupiah(total)}
              </span>
            </span>
            <div className="flex gap-2">
              <button
                type="button"
                onClick={() => dialogRef.current?.close()}
                className="min-h-12 rounded-lg px-4 py-2 text-base hover:bg-muted"
              >
                Batal
              </button>
              {confirm ? (
                <button
                  type="button"
                  onClick={confirmSubmit}
                  disabled={pending}
                  className={buttonClass}
                >
                  {pending ? <Loader2 className="size-4 animate-spin" /> : null}
                  Tetap simpan
                </button>
              ) : (
                <button type="submit" disabled={pending} className={buttonClass}>
                  {pending ? <Loader2 className="size-4 animate-spin" /> : null}
                  Simpan
                </button>
              )}
            </div>
          </div>
        </form>
      </dialog>
    </div>
  )
}
