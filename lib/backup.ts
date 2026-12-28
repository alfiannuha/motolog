import { normalizeDocuments } from './documents.ts'
import type { VehicleDocuments } from './documents.ts'

export const BACKUP_APP = 'MotoLog'
export const BACKUP_VERSION = 2

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

export const BACKUP_TABLES = [
  'vehicles',
  'trips',
  'maintenance_rules',
  'maintenance_logs',
  'maintenance_log_items',
  'fuel_logs',
  'vehicle_specs',
  'trusted_workshops',
  'vehicle_complaints',
  'tire_logs',
  'battery_logs',
] as const

export type BackupTable = (typeof BACKUP_TABLES)[number]

export const BACKUP_COLUMNS: Record<BackupTable, readonly string[]> = {
  vehicles: [
    'id',
    'name',
    'license_plate',
    'vehicle_type',
    'transmission_type',
    'manufacture_year',
    'current_odometer',
    'tax_due_date',
    'plate_due_date',
    'odometer_correction_reason',
    'odometer_correction_at',
    'estimated_daily_km',
    'estimated_odometer',
    'created_at',
    'updated_at',
  ],
  trips: [
    'id',
    'vehicle_id',
    'started_at',
    'ended_at',
    'distance_m',
    'duration_s',
    'avg_speed_kmh',
    'max_speed_kmh',
    'route_points',
    'created_at',
  ],
  maintenance_rules: [
    'id',
    'vehicle_id',
    'part_name',
    'interval_km',
    'interval_months',
    'last_service_odometer',
    'last_service_date',
  ],
  maintenance_logs: [
    'id',
    'vehicle_id',
    'service_date',
    'odometer',
    'workshop_name',
    'total_cost',
    'receipt_image_url',
    'notes',
    'created_at',
  ],
  maintenance_log_items: ['id', 'log_id', 'rule_id', 'item_name', 'item_type', 'cost'],
  fuel_logs: [
    'id',
    'vehicle_id',
    'log_date',
    'odometer',
    'liters',
    'price_per_liter',
    'total_cost',
    'is_full_tank',
    'fuel_type',
    'notes',
    'created_at',
  ],
  vehicle_specs: [
    'id',
    'vehicle_id',
    'engine_oil_spec',
    'transmission_oil_spec',
    'spark_plug_code',
    'front_tire_size',
    'rear_tire_size',
    'battery_type',
    'coolant_capacity',
    'notes',
    'updated_at',
  ],
  trusted_workshops: [
    'id',
    'vehicle_id',
    'name',
    'specialty',
    'address_or_maps_url',
    'phone_number',
    'rating',
    'notes',
    'created_at',
  ],
  vehicle_complaints: [
    'id',
    'vehicle_id',
    'title',
    'symptom_category',
    'severity',
    'is_resolved',
    'resolved_at',
    'resolved_log_id',
    'created_at',
  ],
  tire_logs: [
    'id',
    'vehicle_id',
    'log_date',
    'front_psi',
    'rear_psi',
    'tread_condition',
    'notes',
    'created_at',
  ],
  battery_logs: [
    'id',
    'vehicle_id',
    'check_date',
    'voltage',
    'condition',
    'notes',
    'created_at',
  ],
}

export interface BackupRow {
  id: string
  [column: string]: unknown
}

export interface BackupPhoto {
  contentType: string
  base64: string
}

export interface BackupFile {
  version: number
  exportedAt: string
  data: Record<BackupTable, BackupRow[]>
  photos: Record<string, BackupPhoto>
  documents: Record<string, VehicleDocuments>
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null && !Array.isArray(value)
}

const BASE64_RE = /^[A-Za-z0-9+/]+={0,2}$/

export function parseBackup(
  input: unknown,
): { ok: true; backup: BackupFile } | { ok: false; error: string } {
  if (!isRecord(input)) {
    return { ok: false, error: 'File cadangan bukan JSON yang valid.' }
  }
  if (input.app !== BACKUP_APP) {
    return { ok: false, error: 'File ini bukan cadangan MotoLog.' }
  }
  if (input.version !== 1 && input.version !== BACKUP_VERSION) {
    return {
      ok: false,
      error: `Versi cadangan tidak didukung: ${String(input.version)}.`,
    }
  }
  if (!isRecord(input.data)) {
    return { ok: false, error: 'Isi cadangan tidak lengkap.' }
  }

  const data = {} as Record<BackupTable, BackupRow[]>
  for (const table of BACKUP_TABLES) {
    const raw = input.data[table]
    if (raw === undefined) {
      data[table] = []
      continue
    }
    if (!Array.isArray(raw)) {
      return { ok: false, error: `Data ${table} tidak valid.` }
    }
    const rows: BackupRow[] = []
    for (const row of raw) {
      if (!isRecord(row) || typeof row.id !== 'string' || row.id === '') {
        return { ok: false, error: `Baris ${table} tidak valid.` }
      }
      const clean: BackupRow = { id: row.id }
      for (const column of BACKUP_COLUMNS[table]) {
        if (column in row) clean[column] = row[column]
      }
      rows.push(clean)
    }
    data[table] = rows
  }

  const photos: Record<string, BackupPhoto> = {}
  if (input.photos !== undefined && input.photos !== null) {
    if (!isRecord(input.photos)) {
      return { ok: false, error: 'Data foto cadangan tidak valid.' }
    }
    for (const [path, value] of Object.entries(input.photos)) {
      if (
        path === '' ||
        path.startsWith('/') ||
        path.includes('..') ||
        !isRecord(value) ||
        typeof value.contentType !== 'string' ||
        !value.contentType.startsWith('image/') ||
        typeof value.base64 !== 'string' ||
        value.base64.length % 4 !== 0 ||
        !BASE64_RE.test(value.base64)
      ) {
        return { ok: false, error: `Foto cadangan tidak valid: ${path || '?'}` }
      }
      photos[path] = {
        contentType: value.contentType,
        base64: value.base64,
      }
    }
  }

  const documents: Record<string, VehicleDocuments> = {}
  if (input.documents !== undefined && input.documents !== null) {
    if (!isRecord(input.documents)) {
      return { ok: false, error: 'Data dokumen cadangan tidak valid.' }
    }
    for (const [vehicleId, value] of Object.entries(input.documents)) {
      if (!UUID_RE.test(vehicleId)) {
        return { ok: false, error: `ID kendaraan dokumen tidak valid: ${vehicleId}` }
      }
      documents[vehicleId] = normalizeDocuments(value)
    }
  }

  return {
    ok: true,
    backup: {
      version: input.version,
      exportedAt: typeof input.exportedAt === 'string' ? input.exportedAt : '',
      data,
      photos,
      documents,
    },
  }
}
