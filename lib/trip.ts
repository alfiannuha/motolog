export type GpsFix = {
  lat: number
  lng: number
  accuracy?: number | null
  speed?: number | null
  timestamp: number
}

export type TripPoint = {
  lat: number
  lng: number
  accuracy: number | null
  speed: number | null
  timestamp: number
}

export type GpsGap = { afterIndex: number; seconds: number }

export type FilteredTrack = {
  points: TripPoint[]
  gaps: GpsGap[]
}

export type TripStats = {
  distanceM: number
  durationS: number
  avgSpeedKmh: number
  maxSpeedKmh: number
}

export type SaveTripInput = {
  vehicleId: string
  startedAt: string
  endedAt: string
  points: GpsFix[]
}

export const GPS_MAX_ACCURACY_M = 30
export const GPS_MAX_SPEED_KMH = 250
export const GPS_GAP_SECONDS = 60
export const PRIVACY_HIDDEN_METERS = 200

const EARTH_RADIUS_M = 6371008.8

const toRadians = (degrees: number) => (degrees * Math.PI) / 180
const round1 = (value: number) => Math.round(value * 10) / 10

export function haversineMeters(
  a: Pick<TripPoint, 'lat' | 'lng'>,
  b: Pick<TripPoint, 'lat' | 'lng'>,
): number {
  const dLat = toRadians(b.lat - a.lat)
  const dLng = toRadians(b.lng - a.lng)
  const lat1 = toRadians(a.lat)
  const lat2 = toRadians(b.lat)
  const h =
    Math.sin(dLat / 2) ** 2 +
    Math.cos(lat1) * Math.cos(lat2) * Math.sin(dLng / 2) ** 2
  return 2 * EARTH_RADIUS_M * Math.asin(Math.min(1, Math.sqrt(h)))
}

function normalizeFix(fix: GpsFix): TripPoint | null {
  if (!Number.isFinite(fix.lat) || !Number.isFinite(fix.lng)) return null
  if (Math.abs(fix.lat) > 90 || Math.abs(fix.lng) > 180) return null
  if (!Number.isFinite(fix.timestamp)) return null

  const accuracy =
    typeof fix.accuracy === 'number' &&
    Number.isFinite(fix.accuracy) &&
    fix.accuracy >= 0
      ? fix.accuracy
      : null
  if (accuracy != null && accuracy > GPS_MAX_ACCURACY_M) return null

  const speed =
    typeof fix.speed === 'number' && Number.isFinite(fix.speed) && fix.speed >= 0
      ? fix.speed
      : null

  return {
    lat: fix.lat,
    lng: fix.lng,
    accuracy,
    speed,
    timestamp: fix.timestamp,
  }
}

// Returns the normalized point only when it passes the accuracy, ordering and
// implied-speed checks against the last accepted point.
export function shouldKeepFix(
  last: TripPoint | null,
  fix: GpsFix,
): TripPoint | null {
  const point = normalizeFix(fix)
  if (!point) return null
  if (!last) return point

  const seconds = (point.timestamp - last.timestamp) / 1000
  if (seconds <= 0) return null

  const distance = haversineMeters(last, point)
  const impliedSpeedKmh = (distance / seconds) * 3.6
  if (impliedSpeedKmh > GPS_MAX_SPEED_KMH) return null

  return point
}

export function detectGaps(points: TripPoint[]): GpsGap[] {
  const gaps: GpsGap[] = []
  for (let i = 1; i < points.length; i += 1) {
    const seconds = (points[i].timestamp - points[i - 1].timestamp) / 1000
    if (seconds > GPS_GAP_SECONDS) {
      gaps.push({ afterIndex: i - 1, seconds })
    }
  }
  return gaps
}

export function filterGpsTrack(raw: GpsFix[]): FilteredTrack {
  const points: TripPoint[] = []
  const gaps: GpsGap[] = []

  for (const fix of raw) {
    const last = points.at(-1) ?? null
    const next = shouldKeepFix(last, fix)
    if (!next) continue

    if (last) {
      const seconds = (next.timestamp - last.timestamp) / 1000
      if (seconds > GPS_GAP_SECONDS) {
        gaps.push({ afterIndex: points.length - 1, seconds })
      }
    }
    points.push(next)
  }

  return { points, gaps }
}

export function splitRouteSegments(points: TripPoint[]): TripPoint[][] {
  const segments: TripPoint[][] = []
  let current: TripPoint[] = []

  for (let i = 0; i < points.length; i += 1) {
    if (
      i > 0 &&
      (points[i].timestamp - points[i - 1].timestamp) / 1000 >
        GPS_GAP_SECONDS
    ) {
      if (current.length > 0) segments.push(current)
      current = []
    }
    current.push(points[i])
  }
  if (current.length > 0) segments.push(current)
  return segments
}

export function calculateTripStats(
  track: FilteredTrack,
  startedAt: number,
  endedAt: number,
): TripStats {
  const gapAfter = new Set(track.gaps.map((gap) => gap.afterIndex))
  let distanceM = 0
  let maxSpeedKmh = 0

  for (let i = 1; i < track.points.length; i += 1) {
    if (gapAfter.has(i - 1)) continue
    const previous = track.points[i - 1]
    const point = track.points[i]
    const distance = haversineMeters(previous, point)
    const seconds = (point.timestamp - previous.timestamp) / 1000
    distanceM += distance
    if (seconds > 0) {
      maxSpeedKmh = Math.max(maxSpeedKmh, (distance / seconds) * 3.6)
    }
  }

  const durationS = Math.max(0, Math.round((endedAt - startedAt) / 1000))
  const avgSpeedKmh =
    durationS > 0 ? (distanceM / 1000) / (durationS / 3600) : 0

  return {
    distanceM: Math.round(distanceM),
    durationS,
    avgSpeedKmh: round1(avgSpeedKmh),
    maxSpeedKmh: round1(maxSpeedKmh),
  }
}

// Drop the first and last `hiddenMeters` along the route so home/work cannot
// be read from the saved or shared route.
export function privacyTrimRoute(
  points: TripPoint[],
  hiddenMeters = PRIVACY_HIDDEN_METERS,
): TripPoint[] {
  if (points.length < 2) return []

  const cumulative: number[] = [0]
  for (let i = 1; i < points.length; i += 1) {
    cumulative[i] =
      cumulative[i - 1] + haversineMeters(points[i - 1], points[i])
  }
  const total = cumulative.at(-1) ?? 0
  if (total <= hiddenMeters * 2) return []

  return points.filter(
    (_, i) =>
      cumulative[i] >= hiddenMeters && total - cumulative[i] >= hiddenMeters,
  )
}

export function formatTripDuration(seconds: number): string {
  const total = Math.max(0, Math.round(seconds))
  const hours = Math.floor(total / 3600)
  const minutes = Math.floor((total % 3600) / 60)
  const rest = total % 60

  if (hours > 0) return `${hours} j ${minutes} m`
  if (minutes > 0) return `${minutes} m ${rest} d`
  return `${rest} d`
}

export function formatTripDistance(meters: number): string {
  const value = Math.max(0, meters)
  if (value < 1000) {
    return `${Math.round(value).toLocaleString('id-ID')} m`
  }
  const km = value / 1000
  return `${km.toLocaleString('id-ID', {
    maximumFractionDigits: km >= 100 ? 0 : 1,
  })} km`
}

export function formatTripSpeed(kmh: number): string {
  return `${Math.round(kmh).toLocaleString('id-ID')} km/j`
}

export function formatTripDate(iso: string, withTime = false): string {
  const date = new Date(iso)
  if (Number.isNaN(date.getTime())) return '-'
  return new Intl.DateTimeFormat('id-ID', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    ...(withTime ? { hour: '2-digit', minute: '2-digit' } : {}),
    timeZone: 'Asia/Jakarta',
  }).format(date)
}
