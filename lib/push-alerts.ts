export type AlertStatus = 'warning' | 'critical'

export type AlertCandidate = {
  vehicleId: string
  ruleId: string
  status: AlertStatus
}

export type AlertStateRow = {
  vehicle_id: string
  rule_id: string
  status: string
}

export function alertKey(vehicleId: string, ruleId: string): string {
  return `${vehicleId}:${ruleId}`
}

export function planAlertStateUpdates<T extends AlertCandidate>(
  current: T[],
  stored: AlertStateRow[],
): { toNotify: T[]; stale: AlertStateRow[] } {
  const currentKeys = new Set(
    current.map((alert) => alertKey(alert.vehicleId, alert.ruleId)),
  )
  const storedStatus = new Map(
    stored.map((row) => [alertKey(row.vehicle_id, row.rule_id), row.status]),
  )

  return {
    toNotify: current.filter(
      (alert) =>
        storedStatus.get(alertKey(alert.vehicleId, alert.ruleId)) !== alert.status,
    ),
    stale: stored.filter(
      (row) => !currentKeys.has(alertKey(row.vehicle_id, row.rule_id)),
    ),
  }
}
