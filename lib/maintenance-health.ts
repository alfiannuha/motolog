export type HealthStatus = 'critical' | 'warning' | 'healthy' | 'unconfigured'

export interface HealthRuleInput {
  ruleId: string
  partName: string
  intervalKm: number | null
  intervalMonths: number | null
  lastServiceOdometer: number | null
  lastServiceDate: string | null
}

export interface PartStatus extends HealthRuleInput {
  status: HealthStatus
  remainingKm: number | null
  remainingDays: number | null
  percentageRemaining: number
}

const DAY_MS = 86_400_000
const WARNING_KM = 500
const WARNING_DAYS = 14
const DAYS_PER_MONTH = 30

const SEVERITY: Record<HealthStatus, number> = {
  critical: 0,
  warning: 1,
  healthy: 2,
  unconfigured: 3,
}

function parseDateOnly(value: string | null): number | null {
  if (!value) return null
  const [year, month, day] = value.slice(0, 10).split('-').map(Number)
  if (![year, month, day].every(Number.isFinite)) return null
  const ms = Date.UTC(year, month - 1, day)
  return Number.isFinite(ms) ? ms : null
}

function todayUtc(now: Date): number {
  return Date.UTC(now.getFullYear(), now.getMonth(), now.getDate())
}

function addMonths(fromMs: number, months: number): number {
  const date = new Date(fromMs)
  const originalDay = date.getUTCDate()
  date.setUTCMonth(date.getUTCMonth() + months)
  if (date.getUTCDate() < originalDay) date.setUTCDate(0)
  return date.getTime()
}

export function calculatePartStatus(
  rule: HealthRuleInput,
  currentOdometer: number,
  now: Date = new Date(),
): PartStatus {
  const remainingKm =
    rule.intervalKm != null && rule.lastServiceOdometer != null
      ? rule.lastServiceOdometer + rule.intervalKm - currentOdometer
      : null

  const lastServiceMs = parseDateOnly(rule.lastServiceDate)
  const remainingDays =
    rule.intervalMonths != null && lastServiceMs != null
      ? Math.ceil(
          (addMonths(lastServiceMs, rule.intervalMonths) - todayUtc(now)) / DAY_MS,
        )
      : null

  const status: HealthStatus =
    remainingKm == null && remainingDays == null
      ? 'unconfigured'
      : (remainingKm != null && remainingKm <= 0) ||
          (remainingDays != null && remainingDays <= 0)
        ? 'critical'
        : (remainingKm != null && remainingKm <= WARNING_KM) ||
            (remainingDays != null && remainingDays <= WARNING_DAYS)
          ? 'warning'
          : 'healthy'

  const ratios: number[] = []
  if (remainingKm != null && rule.intervalKm) {
    ratios.push(remainingKm / rule.intervalKm)
  }
  if (remainingDays != null && rule.intervalMonths) {
    ratios.push(remainingDays / (rule.intervalMonths * DAYS_PER_MONTH))
  }

  const percentageRemaining =
    ratios.length === 0
      ? 0
      : Math.max(0, Math.min(100, Math.round(Math.min(...ratios) * 100)))

  return { ...rule, status, remainingKm, remainingDays, percentageRemaining }
}

export function sortByUrgency(parts: PartStatus[]): PartStatus[] {
  return [...parts].sort(
    (a, b) =>
      SEVERITY[a.status] - SEVERITY[b.status] ||
      a.percentageRemaining - b.percentageRemaining,
  )
}
