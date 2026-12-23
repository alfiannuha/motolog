import type { HealthStatus } from '@/lib/maintenance-health'

const DAY_MS = 86_400_000
const LEGAL_WARNING_DAYS = 30

export const FORECAST_WINDOW_DAYS = 90
export const MIN_SPAN_DAYS = 7

export interface OdometerReading {
  date: string
  odometer: number
}

export interface LegalStatus {
  daysRemaining: number
  status: HealthStatus
}

export function daysUntil(date: string, now: Date = new Date()): number {
  const [year, month, day] = date.slice(0, 10).split('-').map(Number)
  const target = Date.UTC(year, month - 1, day)
  const today = Date.UTC(now.getFullYear(), now.getMonth(), now.getDate())
  return Math.ceil((target - today) / DAY_MS)
}

export function getLegalStatus(
  dueDate: string | null | undefined,
  now: Date = new Date(),
  warningDays = LEGAL_WARNING_DAYS,
): LegalStatus | null {
  if (!dueDate) return null

  const daysRemaining = daysUntil(dueDate, now)
  const status: HealthStatus =
    daysRemaining <= 0 ? 'critical' : daysRemaining <= warningDays ? 'warning' : 'healthy'

  return { daysRemaining, status }
}

// Average km/day over readings from the last 90 days. Full history can span
// years and drag the average down. Returns null when fewer than two readings
// (7 days apart) exist, so the UI can skip the projection instead of guessing.
export function estimateDailyKm(
  readings: OdometerReading[],
  now: Date = new Date(),
  windowDays = FORECAST_WINDOW_DAYS,
  minSpanDays = MIN_SPAN_DAYS,
): number | null {
  const today = Date.UTC(now.getFullYear(), now.getMonth(), now.getDate())
  const windowStart = today - windowDays * DAY_MS

  const sorted = [...readings]
    .map((item) => ({
      date: Date.parse(`${item.date.slice(0, 10)}T00:00:00Z`),
      odometer: item.odometer,
    }))
    .filter(
      (item) =>
        Number.isFinite(item.date) &&
        Number.isFinite(item.odometer) &&
        item.date >= windowStart &&
        item.date <= today,
    )
    .sort((a, b) => a.date - b.date)

  if (sorted.length < 2) return null

  const first = sorted[0]
  const last = sorted[sorted.length - 1]
  const spanDays = (last.date - first.date) / DAY_MS
  const distance = last.odometer - first.odometer

  if (spanDays < minSpanDays || distance <= 0) return null

  return distance / spanDays
}

export interface PartForecastInput {
  remainingKm: number | null
  remainingDays: number | null
}

export interface PartForecast {
  dailyKm: number | null
  dueDate: string | null
  daysUntilDue: number | null
  limitingFactor: 'km' | 'time' | null
}

function addDays(from: Date, days: number): string {
  const base = Date.UTC(from.getFullYear(), from.getMonth(), from.getDate())
  return new Date(base + days * DAY_MS).toISOString().slice(0, 10)
}

export function forecastPart(
  part: PartForecastInput,
  dailyKm: number | null,
  now: Date = new Date(),
): PartForecast {
  const daysFromKm =
    part.remainingKm != null && dailyKm != null && dailyKm > 0
      ? Math.floor(part.remainingKm / dailyKm)
      : null
  const daysFromTime = part.remainingDays

  const candidates: { days: number; factor: 'km' | 'time' }[] = []
  if (daysFromKm != null) candidates.push({ days: daysFromKm, factor: 'km' })
  if (daysFromTime != null) candidates.push({ days: daysFromTime, factor: 'time' })

  if (candidates.length === 0) {
    return { dailyKm, dueDate: null, daysUntilDue: null, limitingFactor: null }
  }

  const next = candidates.reduce((min, item) => (item.days < min.days ? item : min))

  return {
    dailyKm,
    dueDate: addDays(now, next.days),
    daysUntilDue: next.days,
    limitingFactor: next.factor,
  }
}
