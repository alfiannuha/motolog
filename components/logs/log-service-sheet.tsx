'use client'

import { Check, Loader2, Plus, ScanLine, Trash2, Wrench } from 'lucide-react'
import { useRouter } from 'next/navigation'
import { useId, useRef, useState, useTransition } from 'react'

import { createMaintenanceLog } from '@/actions/maintenance'
import { scanReceipt } from '@/actions/receipt-ocr'
import { BottomSheet } from '@/components/ui/bottom-sheet'
import { Button } from '@/components/ui/button'
import { FormError } from '@/components/ui/form-error'
import { useToast } from '@/components/ui/toast'
import { enqueueOutbox, newOutboxEntry, notifyStorageCheck } from '@/lib/outbox'
import { compressImage, matchRuleId } from '@/lib/receipt'
import { formatRupiah, parseAmountToNumber } from '@/lib/utils'
import type { PartStatus } from '@/types'

type DraftItem = {
  key: number
  ruleId: string
  itemName: string
  itemType: 'part' | 'service_fee'
  cost: string
}

let uid = 0
const newExtra = (): DraftItem => ({
  key: uid++,
  ruleId: '',
  itemName: '',
  itemType: 'service_fee',
  cost: '',
})

const fieldClass = 'field'

function todayInputValue(): string {
  const now = new Date()
  const offset = now.getTimezoneOffset() * 60_000
  return new Date(now.getTime() - offset).toISOString().slice(0, 10)
}

export function LogServiceSheet({
  open,
  onOpenChange,
  vehicleId,
  currentOdometer,
  parts,
  initialRuleIds = [],
}: {
  open: boolean
  onOpenChange: (open: boolean) => void
  vehicleId: string
  currentOdometer: number
  parts: PartStatus[]
  initialRuleIds?: string[]
}) {
  const toast = useToast()
  const router = useRouter()
  const [items, setItems] = useState<DraftItem[]>(() => {
    const initialIds = initialRuleIds
    return parts
      .filter((part) => initialIds.includes(part.ruleId))
      .map((part) => ({
        key: uid++,
        ruleId: part.ruleId,
        itemName: part.partName,
        itemType: 'part' as const,
        cost: '',
      }))
  })
  const [serviceDate, setServiceDate] = useState(todayInputValue)
  const [odometer, setOdometer] = useState(() => String(currentOdometer))
  const [workshopName, setWorkshopName] = useState('')
  const [notes, setNotes] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [confirm, setConfirm] = useState<string | null>(null)
  const [scanning, setScanning] = useState(false)
  const [receiptFile, setReceiptFile] = useState<File | null>(null)
  const [pending, startTransition] = useTransition()
  const scanInputRef = useRef<HTMLInputElement>(null)

  const selectedIds = new Set(items.map((item) => item.ruleId).filter(Boolean))
  const componentItems = items.filter((item) => item.ruleId !== '')
  const extraItems = items.filter((item) => item.ruleId === '')
  const total = items.reduce(
    (sum, item) => sum + (parseAmountToNumber(item.cost) || 0),
    0,
  )

  function togglePart(part: PartStatus) {
    setError(null)
    setConfirm(null)
    setItems((current) => {
      if (current.some((item) => item.ruleId === part.ruleId)) {
        return current.filter((item) => item.ruleId !== part.ruleId)
      }
      return [
        ...current,
        {
          key: uid++,
          ruleId: part.ruleId,
          itemName: part.partName,
          itemType: 'part' as const,
          cost: '',
        },
      ]
    })
  }

  function patchItem(key: number, patch: Partial<DraftItem>) {
    setError(null)
    setConfirm(null)
    setItems((current) =>
      current.map((item) => (item.key === key ? { ...item, ...patch } : item)),
    )
  }

  async function handleScan(file: File) {
    setError(null)
    setScanning(true)
    try {
      const compressed = await compressImage(file)
      setReceiptFile(compressed)

      const formData = new FormData()
      formData.set('file', compressed)
      const result = await scanReceipt(formData)

      if (!result.success) {
        setError('Gagal membaca nota. Isi manual atau coba foto yang lebih jelas.')
        return
      }

      const { workshopName: scannedWorkshop, serviceDate: scannedDate, totalCost, items: extracted } =
        result.data
      if (scannedDate) setServiceDate(scannedDate)
      if (scannedWorkshop) setWorkshopName(scannedWorkshop)

      const rows =
        extracted.length > 0
          ? extracted
          : totalCost > 0
            ? [{ itemName: 'Total nota', cost: totalCost, itemType: 'service_fee' as const }]
            : []

      if (rows.length > 0) {
        setItems((current) => {
          const next = [...current]
          for (const row of rows) {
            const ruleId = matchRuleId(row.itemName, parts)
            const part = ruleId
              ? parts.find((candidate) => candidate.ruleId === ruleId)
              : undefined
            if (ruleId && part) {
              const existing = next.findIndex((item) => item.ruleId === ruleId)
              const scanned = {
                ruleId,
                itemName: part.partName,
                itemType: 'part' as const,
                cost: String(row.cost),
              }
              if (existing >= 0) next[existing] = { ...next[existing], ...scanned }
              else next.push({ key: uid++, ...scanned })
            } else {
              next.push({
                key: uid++,
                ruleId: '',
                itemName: row.itemName,
                itemType: row.itemType,
                cost: String(row.cost),
              })
            }
          }
          return next
        })
      }
    } catch {
      setError('Foto gagal diproses. Catatan tetap bisa disimpan tanpa foto.')
    } finally {
      setScanning(false)
    }
  }

  function submit(confirmSpike = false) {
    const filled = items.filter(
      (item) => item.itemName.trim() !== '' || parseAmountToNumber(item.cost) > 0,
    )
    if (filled.length === 0) {
      setError('Pilih minimal satu komponen atau tambah jasa')
      return
    }
    if (!serviceDate) {
      setError('Tanggal servis wajib diisi')
      return
    }
    const odometerValue = parseAmountToNumber(odometer)
    if (!Number.isInteger(odometerValue) || odometerValue < 0) {
      setError('Odometer harus bilangan bulat positif')
      return
    }

    const filledItems = filled.map((item) => ({
      itemName: item.itemName.trim(),
      itemType: item.itemType,
      cost: parseAmountToNumber(item.cost) || 0,
      ruleId: item.ruleId || null,
    }))

    if (!navigator.onLine && !confirmSpike) {
      const payload = {
        serviceDate,
        odometer: odometerValue,
        workshopName,
        notes,
        totalCost: total,
        items: filledItems,
      }
      const entry = newOutboxEntry('service', {
        vehicleId,
        label: `Servis ${serviceDate} · ${formatRupiah(total)}`,
        payload,
      })
      if (enqueueOutbox(entry)) {
        toast({
          message: receiptFile
            ? 'Offline — catatan servis masuk antrean (Belum tersinkron). Foto nota belum ikut terkirim.'
            : 'Offline — catatan servis masuk antrean (Belum tersinkron).',
        })
        onOpenChange(false)
      } else {
        setError('Penyimpanan perangkat penuh. Ekspor cadangan lalu coba lagi.')
        notifyStorageCheck()
      }
      return
    }

    const formData = new FormData()
    formData.set('serviceDate', serviceDate)
    formData.set('odometer', String(odometerValue))
    formData.set('workshopName', workshopName)
    formData.set('notes', notes)
    if (receiptFile) formData.set('receiptFile', receiptFile)
    if (confirmSpike) formData.set('confirmSpike', 'true')
    formData.set('items', JSON.stringify(filledItems))
    formData.set('totalCost', String(total))

    setError(null)
    startTransition(async () => {
      try {
        const result = await createMaintenanceLog(vehicleId, formData)
        if (result.ok) {
          toast({ message: 'Servis tersimpan.' })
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

  const formId = useId()

  return (
    <BottomSheet
      open={open}
      onOpenChange={(next) => {
        if (!pending) onOpenChange(next)
      }}
      title="Catat Servis"
      description="Pilih komponen yang diganti, isi biaya dan bengkel, lalu simpan."
      footer={
        <>
          <span className="mr-auto text-base text-muted-foreground">
            Total{' '}
            <span className="ml-1 text-lg font-semibold text-foreground">
              {formatRupiah(total)}
            </span>
          </span>
          {confirm ? (
            <>
              <Button
                type="button"
                variant="ghost"
                onClick={() => setConfirm(null)}
                disabled={pending}
              >
                Kembali
              </Button>
              <Button type="button" onClick={() => submit(true)} disabled={pending}>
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
              <Button
                type="button"
                onClick={() => submit()}
                disabled={pending}
              >
                {pending ? <Loader2 className="size-4 animate-spin" /> : null}
                Simpan
              </Button>
            </>
          )}
        </>
      }
    >
      <form
        id={formId}
        onSubmit={(event) => {
          event.preventDefault()
          submit()
        }}
        className="grid grid-cols-1 gap-4"
      >
        <div className="grid grid-cols-1 gap-2">
          <input
            ref={scanInputRef}
            type="file"
            accept="image/*"
            capture="environment"
            className="hidden"
            onChange={(event) => {
              const file = event.target.files?.[0]
              event.target.value = ''
              if (file) void handleScan(file)
            }}
          />
          <button
            type="button"
            onClick={() => scanInputRef.current?.click()}
            disabled={scanning}
            className="flex min-h-9 items-center justify-center gap-2 rounded-xl border border-dashed border-border bg-muted px-2.5 py-1.5 text-sm font-medium transition-colors duration-150 hover:bg-secondary disabled:opacity-60"
          >
            {scanning ? (
              <Loader2 className="size-4 animate-spin" />
            ) : (
              <ScanLine className="size-4" />
            )}
            {scanning ? 'Menganalisis nota...' : 'Scan Nota dengan AI'}
          </button>
          {receiptFile && !scanning ? (
            <p className="flex items-center gap-2 text-xs text-muted-foreground">
              <span className="min-w-0 break-all">Nota siap disimpan: {receiptFile.name}</span>
              <button
                type="button"
                onClick={() => setReceiptFile(null)}
                className="shrink-0 font-medium text-primary underline-offset-2 hover:underline"
              >
                Hapus foto
              </button>
            </p>
          ) : null}
        </div>

        <div className="grid grid-cols-1 gap-2">
          <span className="text-base font-medium">Komponen</span>
          {parts.length > 0 ? (
            <div
              className="grid grid-cols-1 gap-2 sm:grid-cols-2"
              role="group"
              aria-label="Pilih komponen"
            >
              {parts.map((part) => {
                const checked = selectedIds.has(part.ruleId)
                return (
                  <button
                    key={part.ruleId}
                    type="button"
                    aria-pressed={checked}
                    onClick={() => togglePart(part)}
                    className={`flex min-h-9 items-center gap-2 rounded-xl border px-2.5 py-1.5 text-left text-sm transition-colors duration-150 ${
                      checked
                        ? 'border-primary bg-primary/15 font-medium text-foreground'
                        : 'border-border bg-card hover:bg-muted'
                    }`}
                  >
                    <span
                      className={`grid size-5 shrink-0 place-items-center rounded-md border ${
                        checked
                          ? 'border-primary bg-primary text-primary-foreground'
                          : 'border-input'
                      }`}
                      aria-hidden="true"
                    >
                      {checked ? <Check className="size-3.5" /> : null}
                    </span>
                    <span className="min-w-0 break-words">{part.partName}</span>
                  </button>
                )
              })}
            </div>
          ) : (
            <p className="text-sm text-muted-foreground">
              Belum ada komponen. Tambah jasa atau item lain di bawah.
            </p>
          )}
        </div>

        {componentItems.length > 0 ? (
          <div className="grid grid-cols-1 gap-2">
            <span className="text-base font-medium">Biaya komponen</span>
            {componentItems.map((item) => (
              <div key={item.key} className="flex items-center gap-2">
                <span className="min-w-0 flex-1 text-base break-words">
                  {item.itemName}
                </span>
                <input
                  value={item.cost}
                  onChange={(event) => patchItem(item.key, { cost: event.target.value })}
                  type="text"
                  inputMode="decimal"
                  placeholder="Biaya"
                  aria-label={`Biaya ${item.itemName}`}
                  className="field w-24 flex-none px-3"
                />
                <button
                  type="button"
                  onClick={() =>
                    setItems((current) => current.filter((row) => row.key !== item.key))
                  }
                  aria-label={`Hapus ${item.itemName}`}
                  className="grid min-h-9 min-w-12 place-items-center rounded-xl border border-border text-muted-foreground hover:bg-muted"
                >
                  <Trash2 className="size-4" />
                </button>
              </div>
            ))}
          </div>
        ) : null}

        <div className="grid grid-cols-1 gap-2">
          <div className="flex items-center justify-between">
            <span className="text-base font-medium">Jasa / item lain</span>
            <button
              type="button"
              onClick={() => setItems((current) => [...current, newExtra()])}
              className="flex min-h-8 items-center gap-1 rounded-xl border border-border px-3 py-1.5 text-sm font-medium hover:bg-muted"
            >
              <Plus className="size-4" />
              Tambah
            </button>
          </div>
          {extraItems.map((item) => (
            <div
              key={item.key}
              className="grid grid-cols-1 gap-2 rounded-xl border border-border p-3"
            >
              <input
                value={item.itemName}
                onChange={(event) => patchItem(item.key, { itemName: event.target.value })}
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
                  aria-label="Jenis item"
                  className="field w-28 flex-none px-2"
                >
                  <option value="service_fee">Jasa</option>
                  <option value="part">Part</option>
                </select>
                <input
                  value={item.cost}
                  onChange={(event) => patchItem(item.key, { cost: event.target.value })}
                  type="text"
                  inputMode="decimal"
                  placeholder="Biaya"
                  aria-label="Biaya item"
                  className={`${fieldClass} flex-1`}
                />
                <button
                  type="button"
                  onClick={() =>
                    setItems((current) => current.filter((row) => row.key !== item.key))
                  }
                  aria-label="Hapus item"
                  className="grid min-h-9 min-w-12 place-items-center rounded-xl border border-border text-muted-foreground hover:bg-muted"
                >
                  <Trash2 className="size-4" />
                </button>
              </div>
            </div>
          ))}
        </div>

        <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
          <label className="grid grid-cols-1 gap-1 text-base">
            Tanggal
            <input
              type="date"
              required
              value={serviceDate}
              onChange={(event) => setServiceDate(event.target.value)}
              className={fieldClass}
            />
          </label>
          <label className="grid grid-cols-1 gap-1 text-base">
            Odometer (km)
            <input
              type="text"
              inputMode="numeric"
              required
              value={odometer}
              onChange={(event) => setOdometer(event.target.value)}
              className={`${fieldClass} tabular-nums`}
            />
          </label>
        </div>

        <label className="grid grid-cols-1 gap-1 text-base">
          Nama bengkel (opsional)
          <input
            value={workshopName}
            onChange={(event) => setWorkshopName(event.target.value)}
            maxLength={150}
            placeholder="Mandiri / Bengkel Jaya"
            className={fieldClass}
          />
        </label>

        <details className="rounded-xl border border-border p-3">
          <summary className="cursor-pointer text-base font-medium">
            Catatan & foto nota (opsional)
          </summary>
          <div className="mt-3 grid grid-cols-1 gap-3">
            <label className="grid grid-cols-1 gap-1 text-base">
              Foto nota (maks 5 MB)
              <input
                type="file"
                accept="image/jpeg,image/png,image/webp"
                capture="environment"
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
            </label>
            <label className="grid grid-cols-1 gap-1 text-base">
              Catatan
              <textarea
                rows={2}
                maxLength={2000}
                value={notes}
                onChange={(event) => setNotes(event.target.value)}
                className={fieldClass}
              />
            </label>
          </div>
        </details>

        {confirm ? (
          <p className="rounded-xl bg-due/10 px-3 py-2 text-base text-due">{confirm}</p>
        ) : null}
        {error ? <FormError message={error} onRetry={() => submit()} /> : null}
      </form>
    </BottomSheet>
  )
}

export function LogServiceQuickButton({
  vehicleId,
  currentOdometer,
  parts,
  ruleId,
  label = 'Sudah diganti',
  className,
}: {
  vehicleId: string
  currentOdometer: number
  parts: PartStatus[]
  ruleId: string
  label?: string
  className?: string
}) {
  const [open, setOpen] = useState(false)
  return (
    <>
      <Button
        type="button"
        variant="outline"
        onClick={() => setOpen(true)}
        className={className}
      >
        <Wrench className="size-4" aria-hidden="true" />
        {label}
      </Button>
      {open ? (
        <LogServiceSheet
          open
          onOpenChange={(next) => {
            if (!next) setOpen(false)
          }}
          vehicleId={vehicleId}
          currentOdometer={currentOdometer}
          parts={parts}
          initialRuleIds={[ruleId]}
        />
      ) : null}
    </>
  )
}
