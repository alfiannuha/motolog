'use server'

import { revalidatePath } from 'next/cache'
import { z } from 'zod'

import { validateOdometerReading } from '@/lib/odometer'
import { calculatePartStatus, sortByUrgency } from '@/lib/maintenance-health'
import {
  RECEIPT_BUCKET,
  receiptPath,
  signReceiptUrl,
} from '@/lib/receipt-storage'
import { createServerClient } from '@/lib/supabase/server'
import { parseAmount } from '@/lib/utils'
import type {
  ActionResult,
  MaintenanceLog,
  MaintenanceLogItem,
  MaintenanceLogWithItems,
  VehicleDetail,
} from '@/types'

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

export type MaintenanceLogSnapshot = {
  log: MaintenanceLog
  items: Pick<MaintenanceLogItem, 'rule_id' | 'item_name' | 'item_type' | 'cost'>[]
}

const MAX_RECEIPT_BYTES = 5 * 1024 * 1024
const ALLOWED_RECEIPT_TYPES = ['image/jpeg', 'image/png', 'image/webp']

const emptyToNull = (value: unknown) =>
  typeof value === 'string' && value.trim() === '' ? null : value

const itemSchema = z.object({
  itemName: z.string().trim().min(1, 'Nama item wajib diisi').max(100, 'Nama item maksimal 100 karakter'),
  itemType: z.enum(['part', 'service_fee']),
  cost: z.coerce.number().min(0, 'Biaya tidak boleh negatif'),
  ruleId: z.preprocess(
    emptyToNull,
    z.string().uuid('ID aturan tidak valid').nullable(),
  ),
})

const logSchema = z.object({
  serviceDate: z
    .string()
    .regex(/^\d{4}-\d{2}-\d{2}$/, 'Tanggal servis tidak valid'),
  odometer: z.preprocess(
    parseAmount,
    z.coerce.number().int().min(0, 'Odometer tidak boleh negatif'),
  ),
  workshopName: z.preprocess(
    emptyToNull,
    z.string().trim().max(150, 'Nama bengkel maksimal 150 karakter').nullable(),
  ),
  totalCost: z.coerce.number().min(0, 'Total biaya tidak boleh negatif').default(0),
  notes: z.preprocess(
    emptyToNull,
    z.string().trim().max(2000, 'Catatan maksimal 2000 karakter').nullable(),
  ),
  items: z.array(itemSchema).min(1, 'Tambahkan minimal satu item pekerjaan'),
})

type ParsedItems = z.infer<typeof itemSchema>

function parseItems(raw: unknown): unknown {
  if (typeof raw !== 'string' || raw.trim() === '') return []
  try {
    return JSON.parse(raw)
  } catch {
    return raw
  }
}

export async function getVehicleDetailWithRules(
  vehicleId: string,
): Promise<VehicleDetail | null> {
  const supabase = await createServerClient()
  const [vehicleResult, rulesResult, logsResult] = await Promise.all([
    supabase.from('vehicles').select('*').eq('id', vehicleId).maybeSingle(),
    supabase.from('maintenance_rules').select('*').eq('vehicle_id', vehicleId),
    supabase
      .from('maintenance_logs')
      .select('id')
      .eq('vehicle_id', vehicleId)
      .limit(1),
  ])

  if (vehicleResult.error) throw new Error(vehicleResult.error.message)
  if (rulesResult.error) throw new Error(rulesResult.error.message)
  if (logsResult.error) throw new Error(logsResult.error.message)
  if (!vehicleResult.data) return null

  const vehicle = vehicleResult.data
  const hasHistory = (logsResult.data?.length ?? 0) > 0
  // Standard rules assume last service at vehicle creation; without a real
  // log the part must read "Belum diatur" so the user is asked to fill it in.
  const parts = sortByUrgency(
    rulesResult.data.map((rule) => {
      const part = calculatePartStatus(
        {
          ruleId: rule.id,
          partName: rule.part_name,
          intervalKm: rule.interval_km,
          intervalMonths: rule.interval_months,
          lastServiceOdometer: rule.last_service_odometer,
          lastServiceDate: rule.last_service_date,
        },
        vehicle.current_odometer,
      )
      return hasHistory
        ? part
        : {
            ...part,
            status: 'unconfigured' as const,
            lastServiceOdometer: null,
            lastServiceDate: null,
            remainingKm: null,
            remainingDays: null,
            percentageRemaining: 0,
          }
    }),
  )

  return { vehicle, parts }
}

export async function getMaintenanceHistory(
  vehicleId: string,
): Promise<MaintenanceLogWithItems[]> {
  const supabase = await createServerClient()
  const { data, error } = await supabase
    .from('maintenance_logs')
    .select('*, maintenance_log_items(*)')
    .eq('vehicle_id', vehicleId)
    .order('service_date', { ascending: false })
    .order('created_at', { ascending: false })

  if (error) throw new Error(error.message)

  const logs = data as MaintenanceLogWithItems[]
  return Promise.all(
    logs.map(async (log) => ({
      ...log,
      receipt_image_url: await signReceiptUrl(supabase, log.receipt_image_url),
    })),
  )
}

async function uploadReceipt(
  vehicleId: string,
  file: File,
): Promise<{ ok: true; path: string } | { ok: false; error: string }> {
  if (!ALLOWED_RECEIPT_TYPES.includes(file.type)) {
    return { ok: false, error: 'Format nota harus JPEG, PNG, atau WebP' }
  }
  if (file.size > MAX_RECEIPT_BYTES) {
    return { ok: false, error: 'Ukuran nota maksimal 5 MB' }
  }

  const supabase = await createServerClient()
  const safeName = file.name.replace(/[^a-zA-Z0-9._-]/g, '_')
  const path = `${vehicleId}/${crypto.randomUUID()}-${safeName}`

  const { error } = await supabase.storage
    .from(RECEIPT_BUCKET)
    .upload(path, file, { contentType: file.type, upsert: false })

  if (error) return { ok: false, error: `Gagal upload nota: ${error.message}` }

  return { ok: true, path }
}

function revalidateMaintenance(vehicleId: string) {
  revalidatePath(`/vehicles/${vehicleId}`)
  revalidatePath(`/vehicles/${vehicleId}/history`)
  revalidatePath(`/vehicles/${vehicleId}/analytics`)
  revalidatePath('/')
}

async function getOdometerReadings(
  supabase: Awaited<ReturnType<typeof createServerClient>>,
  vehicleId: string,
  excludeLogId?: string,
) {
  const [logs, fuelLogs] = await Promise.all([
    supabase
      .from('maintenance_logs')
      .select('id, service_date, odometer')
      .eq('vehicle_id', vehicleId),
    supabase
      .from('fuel_logs')
      .select('log_date, odometer')
      .eq('vehicle_id', vehicleId),
  ])

  return [
    ...(logs.data ?? [])
      .filter((log) => log.id !== excludeLogId)
      .map((log) => ({ id: log.id, date: log.service_date, odometer: log.odometer })),
    ...(fuelLogs.data ?? []).map((log) => ({
      date: log.log_date,
      odometer: log.odometer,
    })),
  ]
}

async function checkOdometerReading(
  supabase: Awaited<ReturnType<typeof createServerClient>>,
  vehicleId: string,
  payload: FormData,
  reading: { id?: string; date: string; odometer: number },
): Promise<{ ok: true } | { ok: false; error: string; requiresConfirmation?: boolean }> {
  const readings = await getOdometerReadings(supabase, vehicleId, reading.id)
  const check = validateOdometerReading(reading, readings)
  if (!check.ok) return check
  if (check.requiresConfirmation && payload.get('confirmSpike') !== 'true') {
    return {
      ok: false,
      error: check.message,
      requiresConfirmation: true,
    }
  }
  return { ok: true }
}

// current_odometer is a high-water mark: it only ever moves up, so editing or
// deleting an old log never silently drags the vehicle's mileage back.
async function bumpVehicleOdometer(
  supabase: Awaited<ReturnType<typeof createServerClient>>,
  vehicleId: string,
  odometer: number,
) {
  const { data: vehicle } = await supabase
    .from('vehicles')
    .select('current_odometer')
    .eq('id', vehicleId)
    .maybeSingle()

  if (vehicle && odometer > vehicle.current_odometer) {
    await supabase
      .from('vehicles')
      .update({
        current_odometer: odometer,
        estimated_odometer: null,
        updated_at: new Date().toISOString(),
      })
      .eq('id', vehicleId)
  }
}

// Rule "last service" pointers are derived state: after any log change, replay
// the newest log per linked rule so they never point at a deleted/edited entry.
async function syncRuleLastService(
  supabase: Awaited<ReturnType<typeof createServerClient>>,
  vehicleId: string,
  ruleIds: string[],
) {
  const unique = [...new Set(ruleIds.filter(Boolean))]
  if (unique.length === 0) return

  const { data: items } = await supabase
    .from('maintenance_log_items')
    .select('rule_id, maintenance_logs!inner(service_date, odometer)')
    .eq('maintenance_logs.vehicle_id', vehicleId)
    .in('rule_id', unique)

  type ItemRow = {
    rule_id: string | null
    maintenance_logs: { service_date: string; odometer: number } | null
  }

  const latest = new Map<string, { service_date: string; odometer: number }>()
  for (const row of (items ?? []) as ItemRow[]) {
    const log = row.maintenance_logs
    if (!row.rule_id || !log) continue
    const current = latest.get(row.rule_id)
    if (
      !current ||
      log.service_date > current.service_date ||
      (log.service_date === current.service_date && log.odometer > current.odometer)
    ) {
      latest.set(row.rule_id, log)
    }
  }

  for (const ruleId of unique) {
    const newest = latest.get(ruleId)
    if (!newest) continue
    await supabase
      .from('maintenance_rules')
      .update({
        last_service_odometer: newest.odometer,
        last_service_date: newest.service_date,
      })
      .eq('id', ruleId)
      .eq('vehicle_id', vehicleId)
  }
}

export async function createMaintenanceLog(
  vehicleId: string,
  payload: FormData,
): Promise<ActionResult<MaintenanceLog>> {
  if (!vehicleId) return { ok: false, error: 'ID kendaraan tidak valid' }

  const receiptInput = payload.get('receiptFile')
  const receiptFile =
    receiptInput instanceof File && receiptInput.size > 0 ? receiptInput : null

  const parsed = logSchema.safeParse({
    ...Object.fromEntries(payload),
    items: parseItems(payload.get('items')),
  })
  if (!parsed.success) {
    return { ok: false, error: parsed.error.issues[0].message }
  }

  const { serviceDate, odometer, workshopName, totalCost, notes, items } =
    parsed.data
  const supabase = await createServerClient()

  const odometerCheck = await checkOdometerReading(supabase, vehicleId, payload, {
    date: serviceDate,
    odometer,
  })
  if (!odometerCheck.ok) return odometerCheck

  let receiptUrl: string | null = null
  if (receiptFile) {
    const upload = await uploadReceipt(vehicleId, receiptFile)
    if (!upload.ok) return upload
    receiptUrl = upload.path
  }

  const { data: log, error: logError } = await supabase
    .from('maintenance_logs')
    .insert({
      vehicle_id: vehicleId,
      service_date: serviceDate,
      odometer,
      workshop_name: workshopName,
      total_cost: totalCost,
      receipt_image_url: receiptUrl,
      notes,
    })
    .select()
    .single()

  if (logError) return { ok: false, error: logError.message }

  const { error: itemsError } = await supabase
    .from('maintenance_log_items')
    .insert(
      items.map((item) => ({
        log_id: log.id,
        rule_id: item.ruleId,
        item_name: item.itemName,
        item_type: item.itemType,
        cost: item.cost,
      })),
    )

  if (itemsError) {
    await supabase.from('maintenance_logs').delete().eq('id', log.id)
    if (receiptUrl) {
      const path = receiptPath(receiptUrl)
      if (path) await supabase.storage.from(RECEIPT_BUCKET).remove([path])
    }
    return { ok: false, error: `Gagal menyimpan rincian: ${itemsError.message}` }
  }

  await bumpVehicleOdometer(supabase, vehicleId, odometer)

  await syncRuleLastService(
    supabase,
    vehicleId,
    items.map((item: ParsedItems) => item.ruleId ?? ''),
  )

  revalidateMaintenance(vehicleId)
  return { ok: true, data: log }
}

export async function updateMaintenanceLog(
  logId: string,
  vehicleId: string,
  payload: FormData,
): Promise<ActionResult<MaintenanceLog>> {
  if (!logId || !vehicleId) return { ok: false, error: 'Data servis tidak valid' }

  const receiptInput = payload.get('receiptFile')
  const receiptFile =
    receiptInput instanceof File && receiptInput.size > 0 ? receiptInput : null

  const parsed = logSchema.safeParse({
    ...Object.fromEntries(payload),
    items: parseItems(payload.get('items')),
  })
  if (!parsed.success) {
    return { ok: false, error: parsed.error.issues[0].message }
  }

  const { serviceDate, odometer, workshopName, totalCost, notes, items } = parsed.data
  const supabase = await createServerClient()

  const { data: existing, error: fetchError } = await supabase
    .from('maintenance_logs')
    .select('id, receipt_image_url')
    .eq('id', logId)
    .eq('vehicle_id', vehicleId)
    .maybeSingle()

  if (fetchError) return { ok: false, error: fetchError.message }
  if (!existing) return { ok: false, error: 'Catatan servis tidak ditemukan' }

  const odometerCheck = await checkOdometerReading(supabase, vehicleId, payload, {
    id: logId,
    date: serviceDate,
    odometer,
  })
  if (!odometerCheck.ok) return odometerCheck

  const { data: previousItems } = await supabase
    .from('maintenance_log_items')
    .select('rule_id')
    .eq('log_id', logId)

  let receiptUrl = existing.receipt_image_url
  if (receiptFile) {
    const upload = await uploadReceipt(vehicleId, receiptFile)
    if (!upload.ok) return upload
    receiptUrl = upload.path
  }

  const { data: log, error: updateError } = await supabase
    .from('maintenance_logs')
    .update({
      service_date: serviceDate,
      odometer,
      workshop_name: workshopName,
      total_cost: totalCost,
      receipt_image_url: receiptUrl,
      notes,
    })
    .eq('id', logId)
    .eq('vehicle_id', vehicleId)
    .select()
    .single()

  if (updateError) return { ok: false, error: updateError.message }

  const { error: clearError } = await supabase
    .from('maintenance_log_items')
    .delete()
    .eq('log_id', logId)

  if (clearError) return { ok: false, error: clearError.message }

  const { error: itemsError } = await supabase
    .from('maintenance_log_items')
    .insert(
      items.map((item) => ({
        log_id: logId,
        rule_id: item.ruleId,
        item_name: item.itemName,
        item_type: item.itemType,
        cost: item.cost,
      })),
    )

  if (itemsError) return { ok: false, error: itemsError.message }

  if (receiptFile && existing.receipt_image_url) {
    const oldPath = receiptPath(existing.receipt_image_url)
    if (oldPath) await supabase.storage.from(RECEIPT_BUCKET).remove([oldPath])
  }

  await bumpVehicleOdometer(supabase, vehicleId, odometer)

  const affectedRules = [
    ...(previousItems ?? []).map((item) => item.rule_id ?? ''),
    ...items.map((item) => item.ruleId ?? ''),
  ]
  await syncRuleLastService(supabase, vehicleId, affectedRules)

  revalidateMaintenance(vehicleId)
  return { ok: true, data: log }
}

export async function deleteMaintenanceLog(
  logId: string,
  vehicleId: string,
): Promise<ActionResult<MaintenanceLogSnapshot>> {
  if (!logId || !vehicleId) return { ok: false, error: 'Data servis tidak valid' }

  const supabase = await createServerClient()
  const { data: existing, error: fetchError } = await supabase
    .from('maintenance_logs')
    .select('*')
    .eq('id', logId)
    .eq('vehicle_id', vehicleId)
    .maybeSingle()

  if (fetchError) return { ok: false, error: fetchError.message }
  if (!existing) return { ok: false, error: 'Catatan servis tidak ditemukan' }

  const { data: items } = await supabase
    .from('maintenance_log_items')
    .select('rule_id, item_name, item_type, cost')
    .eq('log_id', logId)

  const { error: itemsError } = await supabase
    .from('maintenance_log_items')
    .delete()
    .eq('log_id', logId)

  if (itemsError) return { ok: false, error: itemsError.message }

  const { error } = await supabase
    .from('maintenance_logs')
    .delete()
    .eq('id', logId)
    .eq('vehicle_id', vehicleId)

  if (error) return { ok: false, error: error.message }

  // shortcut: file nota dibiarkan di storage agar "Urungkan" memulihkan
  // fotonya; pembersihan file yatim menyusul di fase cadangan.

  await syncRuleLastService(
    supabase,
    vehicleId,
    (items ?? []).map((item) => item.rule_id ?? ''),
  )

  revalidateMaintenance(vehicleId)
  return {
    ok: true,
    data: { log: existing, items: items ?? [] },
  }
}

export async function restoreMaintenanceLog(
  vehicleId: string,
  snapshot: MaintenanceLogSnapshot,
): Promise<ActionResult> {
  const log = snapshot?.log
  if (!vehicleId || !log || !UUID_RE.test(log.id)) {
    return { ok: false, error: 'Data pemulihan tidak valid' }
  }

  const parsed = logSchema.safeParse({
    serviceDate: log.service_date,
    odometer: log.odometer,
    workshopName: log.workshop_name,
    totalCost: log.total_cost,
    notes: log.notes,
    items: (snapshot.items ?? []).map((item) => ({
      itemName: item.item_name,
      itemType: item.item_type,
      cost: item.cost,
      ruleId: item.rule_id,
    })),
  })
  if (!parsed.success) return { ok: false, error: parsed.error.issues[0].message }

  const { items, ...fields } = parsed.data
  const supabase = await createServerClient()

  const { error: logError } = await supabase.from('maintenance_logs').insert({
    id: log.id,
    vehicle_id: vehicleId,
    service_date: fields.serviceDate,
    odometer: fields.odometer,
    workshop_name: fields.workshopName,
    total_cost: fields.totalCost,
    notes: fields.notes,
    receipt_image_url: log.receipt_image_url,
  })
  if (logError) return { ok: false, error: logError.message }

  const { error: itemsError } = await supabase.from('maintenance_log_items').insert(
    items.map((item) => ({
      log_id: log.id,
      rule_id: item.ruleId,
      item_name: item.itemName,
      item_type: item.itemType,
      cost: item.cost,
    })),
  )

  if (itemsError) {
    await supabase.from('maintenance_logs').delete().eq('id', log.id)
    return { ok: false, error: `Gagal memulihkan rincian: ${itemsError.message}` }
  }

  await bumpVehicleOdometer(supabase, vehicleId, fields.odometer)
  await syncRuleLastService(
    supabase,
    vehicleId,
    items.map((item) => item.ruleId ?? ''),
  )
  revalidateMaintenance(vehicleId)
  return { ok: true, data: undefined }
}
