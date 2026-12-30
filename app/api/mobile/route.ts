import { NextResponse } from 'next/server'

import { getVehicleExpenseSummary } from '@/actions/analytics'
import {
  createComplaint,
  deleteComplaint,
  getComplaints,
  setComplaintResolved,
} from '@/actions/complaints'
import {
  createBatteryLog,
  createTireLog,
  getBatteryLogs,
  getTireLogs,
} from '@/actions/emergency'
import {
  createFuelLog,
  deleteFuelLog,
  getFuelLogs,
  updateFuelLog,
} from '@/actions/fuel'
import {
  createMaintenanceLog,
  deleteMaintenanceLog,
  getMaintenanceHistory,
  getVehicleDetailWithRules,
  updateMaintenanceLog,
} from '@/actions/maintenance'
import {
  createRideShare,
  listRideShares,
  revokeRideShare,
  updateRideShare,
} from '@/actions/ride-sharing'
import { createRule, deleteRule, updateRule } from '@/actions/rules'
import { getVehicleSpec, upsertVehicleSpec } from '@/actions/specs'
import { getTrip, getTripsState, saveTrip } from '@/actions/trips'
import {
  correctVehicleOdometer,
  createVehicle,
  deleteVehicle,
  getVehicle,
  getVehicles,
  getVehicleDocuments,
  updateOdometer,
  updateVehicleDocuments,
} from '@/actions/vehicles'
import {
  createWorkshop,
  deleteWorkshop,
  getTrustedWorkshops,
  updateWorkshop,
} from '@/actions/workshops'
import {
  accessToken,
  getAccessPin,
  isValidAccessToken,
} from '@/lib/access'

type Params = Record<string, unknown>

function toFormData(params: Params): FormData {
  const form = new FormData()
  for (const [key, value] of Object.entries(params)) {
    if (value == null) {
      form.append(key, '')
    } else if (Array.isArray(value) || (typeof value === 'object' && !(value instanceof Blob))) {
      form.append(key, JSON.stringify(value))
    } else if (typeof value === 'boolean') {
      form.append(key, value ? 'true' : 'false')
    } else {
      form.append(key, String(value))
    }
  }
  return form
}

const str = (params: Params, key: string) => String(params[key] ?? '')

function dispatch(method: string, params: Params): Promise<unknown> | unknown {
  switch (method) {
    case 'vehicles.list':
      return getVehicles()
    case 'vehicles.get':
      return getVehicle(str(params, 'vehicleId'))
    case 'vehicles.create':
      return createVehicle(toFormData(params))
    case 'vehicles.updateOdometer':
      return updateOdometer(
        str(params, 'vehicleId'),
        Number(params.odometer),
        params.confirmSpike === true,
      )
    case 'vehicles.correctOdometer':
      return correctVehicleOdometer(
        str(params, 'vehicleId'),
        Number(params.correctedOdometer),
        str(params, 'reason'),
      )
    case 'vehicles.documents':
      return (async () => {
        const vehicle = await getVehicle(str(params, 'vehicleId'))
        if (!vehicle) throw new Error('Kendaraan tidak ditemukan')
        return getVehicleDocuments(vehicle.id, vehicle)
      })()
    case 'vehicles.updateDocuments':
      return updateVehicleDocuments(
        str(params, 'vehicleId'),
        toFormData(params),
      )
    case 'vehicles.delete':
      return deleteVehicle(str(params, 'vehicleId'))
    case 'vehicles.detail':
      return getVehicleDetailWithRules(str(params, 'vehicleId'))
    case 'maintenance.history':
      return getMaintenanceHistory(str(params, 'vehicleId'))
    case 'maintenance.create':
      return createMaintenanceLog(
        str(params, 'vehicleId'),
        toFormData(params),
      )
    case 'maintenance.update':
      return updateMaintenanceLog(
        str(params, 'logId'),
        str(params, 'vehicleId'),
        toFormData(params),
      )
    case 'maintenance.delete':
      return deleteMaintenanceLog(
        str(params, 'logId'),
        str(params, 'vehicleId'),
      )
    case 'rules.create':
      return createRule(str(params, 'vehicleId'), toFormData(params))
    case 'rules.update':
      return updateRule(
        str(params, 'ruleId'),
        str(params, 'vehicleId'),
        toFormData(params),
      )
    case 'rules.delete':
      return deleteRule(str(params, 'ruleId'), str(params, 'vehicleId'))
    case 'fuel.list':
      return getFuelLogs(str(params, 'vehicleId'))
    case 'fuel.create':
      return createFuelLog(str(params, 'vehicleId'), toFormData(params))
    case 'fuel.update':
      return updateFuelLog(
        str(params, 'logId'),
        str(params, 'vehicleId'),
        toFormData(params),
      )
    case 'fuel.delete':
      return deleteFuelLog(str(params, 'logId'), str(params, 'vehicleId'))
    case 'trips.list':
      return getTripsState()
    case 'trips.get':
      return getTrip(str(params, 'tripId'))
    case 'trips.save':
      return saveTrip(params as never)
    case 'shares.list':
      return listRideShares(str(params, 'tripId'))
    case 'shares.create':
      return createRideShare(params)
    case 'shares.update':
      return updateRideShare(params)
    case 'shares.revoke':
      return revokeRideShare(str(params, 'shareId'))
    case 'specs.get':
      return getVehicleSpec(str(params, 'vehicleId'))
    case 'specs.upsert':
      return upsertVehicleSpec(
        str(params, 'vehicleId'),
        toFormData(params),
      )
    case 'complaints.list':
      return getComplaints(
        str(params, 'vehicleId'),
        params.includeResolved === true,
      )
    case 'complaints.create':
      return createComplaint(str(params, 'vehicleId'), toFormData(params))
    case 'complaints.resolve':
      return setComplaintResolved(
        str(params, 'complaintId'),
        str(params, 'vehicleId'),
        params.resolved === true,
        params.resolvedLogId ? str(params, 'resolvedLogId') : null,
      )
    case 'complaints.delete':
      return deleteComplaint(
        str(params, 'complaintId'),
        str(params, 'vehicleId'),
      )
    case 'workshops.list':
      return getTrustedWorkshops(str(params, 'vehicleId'))
    case 'workshops.create':
      return createWorkshop(str(params, 'vehicleId'), toFormData(params))
    case 'workshops.update':
      return updateWorkshop(
        str(params, 'workshopId'),
        str(params, 'vehicleId'),
        toFormData(params),
      )
    case 'workshops.delete':
      return deleteWorkshop(
        str(params, 'workshopId'),
        str(params, 'vehicleId'),
      )
    case 'analytics.summary':
      return getVehicleExpenseSummary(
        str(params, 'vehicleId'),
        params.months == null ? 6 : Number(params.months),
      )
    case 'tire.list':
      return getTireLogs(str(params, 'vehicleId'))
    case 'tire.create':
      return createTireLog(str(params, 'vehicleId'), toFormData(params))
    case 'battery.list':
      return getBatteryLogs(str(params, 'vehicleId'))
    case 'battery.create':
      return createBatteryLog(str(params, 'vehicleId'), toFormData(params))
    default:
      throw new Error(`Metode tidak dikenal: ${method}`)
  }
}

export async function POST(request: Request) {
  let body: { method?: unknown; params?: unknown }
  try {
    body = await request.json()
  } catch {
    return NextResponse.json(
      { ok: false, error: 'Permintaan tidak valid' },
      { status: 400 },
    )
  }
  const method = typeof body.method === 'string' ? body.method : ''
  const params =
    body.params && typeof body.params === 'object'
      ? (body.params as Params)
      : {}

  if (method === 'auth.login') {
    const pin = str(params, 'pin').trim()
    if (pin !== getAccessPin()) {
      return NextResponse.json(
        { ok: false, error: 'PIN salah. Coba lagi.' },
        { status: 401 },
      )
    }
    return NextResponse.json({ ok: true, data: { token: accessToken() } })
  }

  const header = request.headers.get('authorization') ?? ''
  const token = header.startsWith('Bearer ') ? header.slice(7) : ''
  if (!isValidAccessToken(token)) {
    return NextResponse.json(
      { ok: false, error: 'Sesi berakhir. Masukkan PIN lagi.' },
      { status: 401 },
    )
  }

  try {
    const result = await dispatch(method, params)
    if (
      result &&
      typeof result === 'object' &&
      'ok' in (result as Record<string, unknown>)
    ) {
      return NextResponse.json(result)
    }
    return NextResponse.json({ ok: true, data: result ?? null })
  } catch (error) {
    const message =
      error instanceof Error ? error.message : 'Terjadi kesalahan server'
    return NextResponse.json({ ok: false, error: message }, { status: 500 })
  }
}
