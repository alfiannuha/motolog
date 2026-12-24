'use client'

import { CloudOff, Loader2, RefreshCw, WifiOff } from 'lucide-react'
import { useRouter } from 'next/navigation'
import { useEffect, useRef, useState, useSyncExternalStore } from 'react'

import { createFuelLog } from '@/actions/fuel'
import { createMaintenanceLog } from '@/actions/maintenance'
import { updateOdometer } from '@/actions/vehicles'
import { useToast } from '@/components/ui/toast'
import {
  OUTBOX_EVENT,
  currentOutboxRaw,
  parseOutbox,
  readOutbox,
  removeOutboxEntry,
} from '@/lib/outbox'
import type { OutboxEntry } from '@/lib/outbox'

function subscribeOnline(callback: () => void) {
  window.addEventListener('online', callback)
  window.addEventListener('offline', callback)
  return () => {
    window.removeEventListener('online', callback)
    window.removeEventListener('offline', callback)
  }
}

function subscribeOutbox(callback: () => void) {
  window.addEventListener(OUTBOX_EVENT, callback)
  window.addEventListener('storage', callback)
  return () => {
    window.removeEventListener(OUTBOX_EVENT, callback)
    window.removeEventListener('storage', callback)
  }
}

async function sendEntry(entry: OutboxEntry) {
  if (entry.kind === 'odometer') {
    return updateOdometer(entry.vehicleId, entry.payload.odometer)
  }
  const formData = new FormData()
  if (entry.kind === 'fuel') {
    const payload = entry.payload
    formData.set('logDate', payload.logDate)
    formData.set('odometer', String(payload.odometer))
    formData.set('pricePerLiter', String(payload.pricePerLiter))
    formData.set('totalCost', String(payload.totalCost))
    formData.set('fuelType', payload.fuelType)
    formData.set('notes', payload.notes)
    if (payload.isFullTank) formData.set('isFullTank', 'true')
    return createFuelLog(entry.vehicleId, formData)
  }
  const payload = entry.payload
  formData.set('serviceDate', payload.serviceDate)
  formData.set('odometer', String(payload.odometer))
  formData.set('workshopName', payload.workshopName)
  formData.set('notes', payload.notes)
  formData.set('totalCost', String(payload.totalCost))
  formData.set('items', JSON.stringify(payload.items))
  return createMaintenanceLog(entry.vehicleId, formData)
}

export function StatusBanners() {
  const router = useRouter()
  const toast = useToast()
  const online = useSyncExternalStore(
    subscribeOnline,
    () => navigator.onLine,
    () => true,
  )
  const raw = useSyncExternalStore(subscribeOutbox, currentOutboxRaw, () => '[]')
  const entries = parseOutbox(raw)
  const syncingRef = useRef(false)
  const [syncing, setSyncing] = useState(false)
  const [storageFull, setStorageFull] = useState(false)
  const [updateReady, setUpdateReady] = useState(false)

  useEffect(() => {
    const checkStorage = () => {
      if (!navigator.storage?.estimate) return
      navigator.storage
        .estimate()
        .then(({ usage, quota }) => {
          if (quota && usage != null && usage / quota >= 0.9) setStorageFull(true)
        })
        .catch(() => undefined)
    }
    const showUpdate = () => setUpdateReady(true)
    const showStorage = () => setStorageFull(true)
    window.addEventListener('motolog:storage-check', checkStorage)
    window.addEventListener('motolog:storage-full', showStorage)
    window.addEventListener('motolog:update-available', showUpdate)
    checkStorage()
    return () => {
      window.removeEventListener('motolog:storage-check', checkStorage)
      window.removeEventListener('motolog:storage-full', showStorage)
      window.removeEventListener('motolog:update-available', showUpdate)
    }
  }, [])

  useEffect(() => {
    if (!online || entries.length === 0 || syncingRef.current) return
    syncingRef.current = true
    setSyncing(true)
    const run = async () => {
      let synced = 0
      let failedMessage: string | null = null
      while (navigator.onLine) {
        const current = readOutbox(window.localStorage)
        if (current.length === 0) break
        const entry = current[0]
        try {
          const result = await sendEntry(entry)
          removeOutboxEntry(window.localStorage, entry.id)
          window.dispatchEvent(new Event(OUTBOX_EVENT))
          if (result.ok) {
            synced += 1
          } else {
            failedMessage = result.error
          }
        } catch {
          break
        }
      }
      syncingRef.current = false
      setSyncing(false)
      if (synced > 0) {
        toast({ message: `${synced} catatan antrean berhasil tersinkron.` })
        router.refresh()
      }
      if (failedMessage) {
        toast({ message: `Antrean ditolak: ${failedMessage}`, kind: 'error' })
      }
    }
    void run()
    // entries sengaja tidak masuk deps: dipicu oleh raw string
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [online, raw])

  const pending = entries.length
  const showOffline = !online
  const showStorage = storageFull
  if (!showOffline && pending === 0 && !storageFull && !updateReady) return null

  return (
    <div className="safe-top pointer-events-none fixed inset-x-0 top-0 z-[55] flex flex-col items-center gap-1.5 px-3 pt-2 motion-fade">
      {updateReady ? (
        <div className="pointer-events-auto flex flex-wrap items-center justify-center gap-2 rounded-2xl bg-primary px-4 py-2 text-base font-medium text-primary-foreground shadow-lg">
          <RefreshCw className="size-4 shrink-0" aria-hidden="true" />
          <span>Versi baru tersedia.</span>
          <button
            type="button"
            onClick={() => window.location.reload()}
            className="min-h-10 rounded-lg bg-primary-foreground/20 px-3 py-1 text-sm font-semibold"
          >
            Muat ulang
          </button>
        </div>
      ) : null}

      {showOffline ? (
        <span className="pointer-events-auto flex items-center gap-1.5 rounded-full bg-due px-3 py-1.5 text-xs font-semibold text-background shadow-lg">
          <WifiOff className="size-3.5" aria-hidden="true" />
          Mode offline — menampilkan data tersimpan
        </span>
      ) : null}

      {pending > 0 ? (
        <span
          role="status"
          className="pointer-events-auto flex items-center gap-1.5 rounded-full bg-due px-3 py-1.5 text-xs font-semibold text-background shadow-lg"
        >
          {syncing ? (
            <Loader2 className="size-3.5 animate-spin" aria-hidden="true" />
          ) : (
            <CloudOff className="size-3.5" aria-hidden="true" />
          )}
          {syncing
            ? `Menyinkronkan ${pending} catatan…`
            : `${pending} catatan belum tersinkron`}
        </span>
      ) : null}

      {showStorage ? (
        <div className="pointer-events-auto flex flex-wrap items-center justify-center gap-2 rounded-2xl bg-card px-4 py-2 text-base font-medium text-card-foreground shadow-lg ring-1 ring-overdue/40">
          <span>Penyimpanan perangkat hampir penuh.</span>
          <a
            href="/api/backup"
            download
            className="min-h-10 rounded-lg bg-primary px-3 py-1.5 text-sm font-semibold text-primary-foreground"
          >
            Ekspor cadangan
          </a>
        </div>
      ) : null}
    </div>
  )
}
