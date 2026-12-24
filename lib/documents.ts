export const DOCUMENT_FIELDS = [
  {
    key: 'taxDueDate',
    label: 'Pajak tahunan (STNK)',
    hint: 'Jatuh tempo PKB tahunan.',
  },
  {
    key: 'plateDueDate',
    label: 'Ganti plat (5 tahunan)',
    hint: 'Jatuh tempo ganti kaleng / plat nomor.',
  },
  {
    key: 'insuranceDueDate',
    label: 'Asuransi',
    hint: 'Masa berlaku polis asuransi.',
  },
  {
    key: 'emissionDueDate',
    label: 'Uji emisi',
    hint: 'Jatuh tempo uji emisi kendaraan.',
  },
  {
    key: 'simDueDate',
    label: 'SIM',
    hint: 'Masa berlaku SIM pemilik.',
  },
] as const

export type DocumentFieldKey = (typeof DOCUMENT_FIELDS)[number]['key']
export type VehicleDocuments = Record<DocumentFieldKey, string | null>

const DATE_RE = /^\d{4}-\d{2}-\d{2}$/

function cleanDate(value: unknown): string | null {
  if (typeof value !== 'string') return null
  const text = value.trim()
  if (!DATE_RE.test(text)) return null
  const parsed = new Date(`${text}T00:00:00Z`)
  if (Number.isNaN(parsed.getTime()) || parsed.toISOString().slice(0, 10) !== text) {
    return null
  }
  return text
}

export function emptyDocuments(): VehicleDocuments {
  return {
    taxDueDate: null,
    plateDueDate: null,
    insuranceDueDate: null,
    emissionDueDate: null,
    simDueDate: null,
  }
}

export function normalizeDocuments(input: unknown): VehicleDocuments {
  const source =
    input && typeof input === 'object' ? (input as Record<string, unknown>) : {}
  const result = emptyDocuments()
  for (const field of DOCUMENT_FIELDS) {
    result[field.key] = cleanDate(source[field.key])
  }
  return result
}

export function documentsFromVehicle(vehicle: {
  tax_due_date: string | null
  plate_due_date: string | null
}): VehicleDocuments {
  return normalizeDocuments({
    taxDueDate: vehicle.tax_due_date,
    plateDueDate: vehicle.plate_due_date,
  })
}
