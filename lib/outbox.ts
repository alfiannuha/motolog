export type OutboxKind = 'odometer' | 'service' | 'fuel'

export type OutboxServiceItem = {
  itemName: string
  itemType: 'part' | 'service_fee'
  cost: number
  ruleId: string | null
}

export type OutboxPayloadMap = {
  odometer: { odometer: number }
  service: {
    serviceDate: string
    odometer: number
    workshopName: string
    notes: string
    totalCost: number
    items: OutboxServiceItem[]
  }
  fuel: {
    logDate: string
    odometer: number
    pricePerLiter: number
    totalCost: number
    fuelType: string
    notes: string
    isFullTank: boolean
  }
}

export type OutboxEntry = {
  [K in OutboxKind]: {
    id: string
    kind: K
    createdAt: number
    vehicleId: string
    label: string
    payload: OutboxPayloadMap[K]
  }
}[OutboxKind]

export const OUTBOX_KEY = 'motolog-outbox-v1'

export interface StorageLike {
  getItem(key: string): string | null
  setItem(key: string, value: string): void
}

const KINDS: OutboxKind[] = ['odometer', 'service', 'fuel']

function isEntry(value: unknown): value is OutboxEntry {
  if (!value || typeof value !== 'object') return false
  const item = value as Record<string, unknown>
  return (
    typeof item.id === 'string' &&
    typeof item.vehicleId === 'string' &&
    typeof item.label === 'string' &&
    typeof item.createdAt === 'number' &&
    typeof item.kind === 'string' &&
    KINDS.includes(item.kind as OutboxKind) &&
    typeof item.payload === 'object' &&
    item.payload !== null
  )
}

export function parseOutbox(raw: string | null): OutboxEntry[] {
  if (!raw) return []
  try {
    const parsed = JSON.parse(raw)
    return Array.isArray(parsed) ? parsed.filter(isEntry) : []
  } catch {
    return []
  }
}

export function readOutbox(storage: StorageLike): OutboxEntry[] {
  return parseOutbox(storage.getItem(OUTBOX_KEY))
}

export function addOutboxEntry(storage: StorageLike, entry: OutboxEntry): boolean {
  const next = [...readOutbox(storage), entry]
  try {
    storage.setItem(OUTBOX_KEY, JSON.stringify(next))
    return true
  } catch {
    return false
  }
}

export function removeOutboxEntry(storage: StorageLike, id: string): boolean {
  const current = readOutbox(storage)
  const next = current.filter((entry) => entry.id !== id)
  if (next.length === current.length) return false
  try {
    storage.setItem(OUTBOX_KEY, JSON.stringify(next))
    return true
  } catch {
    return false
  }
}

export const OUTBOX_EVENT = 'motolog:outbox'

export function enqueueOutbox(entry: OutboxEntry): boolean {
  if (typeof window === 'undefined') return false
  try {
    const ok = addOutboxEntry(window.localStorage, entry)
    if (ok) window.dispatchEvent(new Event(OUTBOX_EVENT))
    return ok
  } catch {
    return false
  }
}

export function notifyStorageCheck() {
  if (typeof window === 'undefined') return
  window.dispatchEvent(new Event('motolog:storage-full'))
  window.dispatchEvent(new Event('motolog:storage-check'))
}

export function currentOutboxRaw(): string {
  if (typeof window === 'undefined') return '[]'
  try {
    return window.localStorage.getItem(OUTBOX_KEY) ?? '[]'
  } catch {
    return '[]'
  }
}

export function newOutboxEntry<K extends OutboxKind>(
  kind: K,
  input: { vehicleId: string; label: string; payload: OutboxPayloadMap[K] },
): Extract<OutboxEntry, { kind: K }> {
  return {
    id: typeof crypto !== 'undefined' && 'randomUUID' in crypto
      ? crypto.randomUUID()
      : `${Date.now()}-${Math.random().toString(36).slice(2)}`,
    kind,
    createdAt: Date.now(),
    vehicleId: input.vehicleId,
    label: input.label,
    payload: input.payload,
  } as Extract<OutboxEntry, { kind: K }>
}
