import { calculatePartStatus } from '@/lib/maintenance-health'
import { getWebPush } from '@/lib/push'
import {
  alertKey,
  planAlertStateUpdates,
  type AlertStatus,
} from '@/lib/push-alerts'
import { createServiceClient } from '@/lib/supabase/server'
import type { PartStatus, Vehicle } from '@/types'

type PendingAlert = {
  vehicleId: string
  ruleId: string
  status: AlertStatus
  vehicle: Vehicle
  part: PartStatus
}

function message(alert: PendingAlert) {
  const { vehicle, part } = alert
  const body =
    part.status === 'critical'
      ? part.remainingKm != null && part.remainingKm <= 0
        ? `Lewat ${Math.abs(part.remainingKm).toLocaleString('id-ID')} km dari jadwal`
        : 'Sudah lewat jadwal servis'
      : part.remainingKm != null
        ? `Sisa ${part.remainingKm.toLocaleString('id-ID')} km lagi`
        : `Sisa ${part.remainingDays ?? 0} hari lagi`

  return {
    title: `${part.partName} perlu servis`,
    body: `${vehicle.name} (${vehicle.license_plate}) — ${body}`,
    url: `/vehicles/${vehicle.id}`,
  }
}

function isInvalidSubscription(error: unknown): boolean {
  const statusCode = (error as { statusCode?: number }).statusCode
  return statusCode === 404 || statusCode === 410
}

export async function sendMaintenanceAlerts(): Promise<{
  ok: boolean
  alerts: number
  sent: number
  removed: number
}> {
  const supabase = createServiceClient()
  const [
    vehiclesResult,
    rulesResult,
    logsResult,
    subscriptionsResult,
    statesResult,
  ] = await Promise.all([
    supabase.from('vehicles').select('*'),
    supabase.from('maintenance_rules').select('*'),
    supabase.from('maintenance_logs').select('vehicle_id'),
    supabase.from('push_subscriptions').select('endpoint, p256dh, auth'),
    supabase.from('push_alert_state').select('vehicle_id, rule_id, status'),
  ])

  if (vehiclesResult.error) throw new Error(vehiclesResult.error.message)
  if (rulesResult.error) throw new Error(rulesResult.error.message)
  if (logsResult.error) throw new Error(logsResult.error.message)
  if (subscriptionsResult.error) throw new Error(subscriptionsResult.error.message)
  if (statesResult.error) throw new Error(statesResult.error.message)

  const rulesByVehicle = new Map<string, typeof rulesResult.data>()
  for (const rule of rulesResult.data) {
    const list = rulesByVehicle.get(rule.vehicle_id)
    if (list) list.push(rule)
    else rulesByVehicle.set(rule.vehicle_id, [rule])
  }
  const vehiclesWithHistory = new Set(
    logsResult.data.map((log) => log.vehicle_id),
  )

  const pending: PendingAlert[] = []
  for (const vehicle of vehiclesResult.data) {
    if (!vehiclesWithHistory.has(vehicle.id)) continue
    for (const rule of rulesByVehicle.get(vehicle.id) ?? []) {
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
      if (part.status === 'warning' || part.status === 'critical') {
        pending.push({
          vehicleId: vehicle.id,
          ruleId: rule.id,
          status: part.status,
          vehicle: vehicle as Vehicle,
          part,
        })
      }
    }
  }

  const { toNotify, stale } = planAlertStateUpdates(
    pending,
    statesResult.data,
  )

  for (const row of stale) {
    await supabase
      .from('push_alert_state')
      .delete()
      .eq('vehicle_id', row.vehicle_id)
      .eq('rule_id', row.rule_id)
  }

  if (toNotify.length === 0) {
    return { ok: true, alerts: 0, sent: 0, removed: 0 }
  }

  const subscriptions = subscriptionsResult.data
  if (!subscriptions.length) {
    return { ok: true, alerts: toNotify.length, sent: 0, removed: 0 }
  }

  const webpush = getWebPush()
  const invalidEndpoints = new Set<string>()
  const delivered = new Set<string>()
  let sent = 0
  let removed = 0

  for (const subscription of subscriptions) {
    const target = {
      endpoint: subscription.endpoint,
      keys: { p256dh: subscription.p256dh, auth: subscription.auth },
    }

    for (const alert of toNotify) {
      try {
        await webpush.sendNotification(target, JSON.stringify(message(alert)))
        sent++
        delivered.add(`${alertKey(alert.vehicleId, alert.ruleId)}:${alert.status}`)
      } catch (error) {
        if (isInvalidSubscription(error)) {
          if (!invalidEndpoints.has(subscription.endpoint)) {
            await supabase
              .from('push_subscriptions')
              .delete()
              .eq('endpoint', subscription.endpoint)
            invalidEndpoints.add(subscription.endpoint)
            removed++
          }
          break
        }
      }
    }
  }

  const notified = toNotify.filter((alert) =>
    delivered.has(`${alertKey(alert.vehicleId, alert.ruleId)}:${alert.status}`),
  )
  if (notified.length > 0) {
    const { error } = await supabase.from('push_alert_state').upsert(
      notified.map((alert) => ({
        vehicle_id: alert.vehicleId,
        rule_id: alert.ruleId,
        status: alert.status,
        notified_at: new Date().toISOString(),
      })),
      { onConflict: 'vehicle_id,rule_id' },
    )
    if (error) throw new Error(error.message)
  }

  return { ok: true, alerts: toNotify.length, sent, removed }
}
