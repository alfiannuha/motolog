const DAY_MS = 86_400_000
const SPIKE_KM_PER_DAY = 1000

export interface OdometerRecord {
  id?: string
  date: string
  odometer: number
}

export type OdometerReadingResult =
  | { ok: true; requiresConfirmation: false }
  | { ok: true; requiresConfirmation: true; message: string }
  | { ok: false; error: string }

export type OdometerCorrectionResult =
  | { ok: true; correctedOdometer: number; reason: string }
  | { ok: false; error: string }

function parseDay(date: string): number | null {
  const match = /^(\d{4})-(\d{2})-(\d{2})/.exec(date)
  if (!match) return null
  const ms = Date.UTC(Number(match[1]), Number(match[2]) - 1, Number(match[3]))
  return Number.isFinite(ms) ? ms : null
}

function validOdometer(value: number): boolean {
  return Number.isInteger(value) && value >= 0
}

export function isOdometerSpike(deltaKm: number, days: number): boolean {
  return deltaKm > Math.max(1, Math.round(days)) * SPIKE_KM_PER_DAY
}

// Backdated records must fall between the odometer of the reading before and
// after them. Spikes over 1.000 km/day ask for confirmation instead of failing.
export function validateOdometerReading(
  reading: OdometerRecord,
  existing: OdometerRecord[],
): OdometerReadingResult {
  if (!Number.isInteger(reading.odometer)) {
    return { ok: false, error: 'Odometer harus bilangan bulat' }
  }
  if (reading.odometer < 0) {
    return { ok: false, error: 'Odometer tidak boleh negatif' }
  }
  const day = parseDay(reading.date)
  if (day == null) return { ok: false, error: 'Tanggal tidak valid' }

  const others = existing
    .filter((item) => !(reading.id != null && item.id === reading.id))
    .map((item) => ({ ...item, day: parseDay(item.date) }))
    .filter(
      (item): item is OdometerRecord & { day: number } =>
        item.day != null && validOdometer(item.odometer),
    )

  const before = others
    .filter((item) => item.day < day)
    .sort((a, b) => a.day - b.day || a.odometer - b.odometer)
  const after = others
    .filter((item) => item.day > day)
    .sort((a, b) => a.day - b.day || a.odometer - b.odometer)
  const prev = before[before.length - 1]
  const next = after[0]

  const format = (value: number) => value.toLocaleString('id-ID')

  if (prev && reading.odometer < prev.odometer) {
    return {
      ok: false,
      error: `Odometer tidak boleh lebih kecil dari ${format(prev.odometer)} km (catatan ${prev.date})`,
    }
  }
  if (next && reading.odometer > next.odometer) {
    return {
      ok: false,
      error: `Odometer tidak boleh lebih besar dari ${format(next.odometer)} km (catatan ${next.date})`,
    }
  }

  if (prev) {
    const days = Math.max(1, Math.round((day - prev.day) / DAY_MS))
    const delta = reading.odometer - prev.odometer
    if (isOdometerSpike(delta, days)) {
      return {
        ok: true,
        requiresConfirmation: true,
        message: `Kenaikan ${format(delta)} km dalam ${days} hari melebihi 1.000 km/hari. Konfirmasi untuk tetap menyimpan.`,
      }
    }
  }

  return { ok: true, requiresConfirmation: false }
}

// "Koreksi odometer" allows lowering the odometer for typos or a swapped
// speedometer, as long as the reason is recorded.
export function validateOdometerCorrection(input: {
  correctedOdometer: number
  reason: string
}): OdometerCorrectionResult {
  const reason = input.reason.trim()
  if (reason === '') return { ok: false, error: 'Alasan koreksi wajib diisi' }
  if (!Number.isInteger(input.correctedOdometer)) {
    return { ok: false, error: 'Odometer harus bilangan bulat' }
  }
  if (input.correctedOdometer < 0) {
    return { ok: false, error: 'Odometer tidak boleh negatif' }
  }
  return { ok: true, correctedOdometer: input.correctedOdometer, reason }
}
