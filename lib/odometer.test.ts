import assert from 'node:assert/strict'
import { test } from 'node:test'

import {
  validateOdometerCorrection,
  validateOdometerReading,
} from './odometer.ts'
import type { OdometerRecord } from './odometer.ts'

const EXISTING: OdometerRecord[] = [
  { id: 'a', date: '2026-01-01', odometer: 1000 },
  { id: 'b', date: '2026-01-20', odometer: 2000 },
]

test('catatan mundur valid jika di antara km sebelum dan sesudahnya', () => {
  const result = validateOdometerReading(
    { date: '2026-01-10', odometer: 1500 },
    EXISTING,
  )
  assert.deepEqual(result, { ok: true, requiresConfirmation: false })
})

test('batas km catatan sebelum dan sesudah boleh sama', () => {
  assert.equal(
    validateOdometerReading({ date: '2026-01-10', odometer: 1000 }, EXISTING)
      .ok,
    true,
  )
  assert.equal(
    validateOdometerReading({ date: '2026-01-10', odometer: 2000 }, EXISTING)
      .ok,
    true,
  )
})

test('catatan mundur ditolak jika di luar rentang tetangganya', () => {
  const tooLow = validateOdometerReading(
    { date: '2026-01-10', odometer: 999 },
    EXISTING,
  )
  assert.equal(tooLow.ok, false)
  if (!tooLow.ok) assert.match(tooLow.error, /tidak boleh lebih kecil/i)

  const tooHigh = validateOdometerReading(
    { date: '2026-01-10', odometer: 2001 },
    EXISTING,
  )
  assert.equal(tooHigh.ok, false)
  if (!tooHigh.ok) assert.match(tooHigh.error, /tidak boleh lebih besar/i)
})

test('catatan paling awal dibatasi catatan sesudahnya', () => {
  const ok = validateOdometerReading(
    { date: '2025-12-01', odometer: 1000 },
    EXISTING,
  )
  assert.equal(ok.ok, true)

  const tooHigh = validateOdometerReading(
    { date: '2025-12-01', odometer: 1001 },
    EXISTING,
  )
  assert.equal(tooHigh.ok, false)
})

test('catatan terbaru tidak boleh lebih kecil dari catatan sebelumnya', () => {
  const tooLow = validateOdometerReading(
    { date: '2026-02-01', odometer: 1999 },
    EXISTING,
  )
  assert.equal(tooLow.ok, false)

  const ok = validateOdometerReading(
    { date: '2026-02-01', odometer: 2500 },
    EXISTING,
  )
  assert.deepEqual(ok, { ok: true, requiresConfirmation: false })
})

test('mengedit catatan mengecualikan dirinya sendiri', () => {
  const readings = [
    { id: 'a', date: '2026-01-01', odometer: 1000 },
    { id: 'edit', date: '2026-01-10', odometer: 999 },
    { id: 'b', date: '2026-01-20', odometer: 2000 },
  ]
  const result = validateOdometerReading(
    { id: 'edit', date: '2026-01-10', odometer: 1500 },
    readings,
  )
  assert.deepEqual(result, { ok: true, requiresConfirmation: false })
})

test('lonjakan tepat 1.000 km/hari tidak minta konfirmasi', () => {
  const result = validateOdometerReading(
    { date: '2026-01-02', odometer: 2000 },
    [{ id: 'a', date: '2026-01-01', odometer: 1000 }],
  )
  assert.deepEqual(result, { ok: true, requiresConfirmation: false })
})

test('lonjakan lebih dari 1.000 km/hari minta konfirmasi, bukan ditolak', () => {
  const result = validateOdometerReading(
    { date: '2026-01-02', odometer: 2001 },
    [{ id: 'a', date: '2026-01-01', odometer: 1000 }],
  )
  assert.equal(result.ok, true)
  if (result.ok) {
    assert.equal(result.requiresConfirmation, true)
    if (result.requiresConfirmation) {
      assert.match(result.message, /konfirmasi/i)
    }
  }
})

test('lonjakan dihitung per hari pada rentang beberapa hari', () => {
  const readings = [{ id: 'a', date: '2026-01-01', odometer: 1000 }]
  const exact = validateOdometerReading(
    { date: '2026-01-03', odometer: 3000 },
    readings,
  )
  assert.equal(exact.ok, true)
  if (exact.ok) assert.equal(exact.requiresConfirmation, false)

  const spike = validateOdometerReading(
    { date: '2026-01-03', odometer: 3001 },
    readings,
  )
  assert.equal(spike.ok, true)
  if (spike.ok) assert.equal(spike.requiresConfirmation, true)
})

test('odometer tidak valid: pecahan, negatif, tanggal rusak', () => {
  assert.equal(
    validateOdometerReading({ date: '2026-01-10', odometer: 1500.5 }, EXISTING)
      .ok,
    false,
  )
  assert.equal(
    validateOdometerReading({ date: '2026-01-10', odometer: -1 }, EXISTING).ok,
    false,
  )
  assert.equal(
    validateOdometerReading({ date: '10-01-2026', odometer: 1500 }, EXISTING).ok,
    false,
  )
})

test('koreksi odometer boleh turun dengan alasan tercatat', () => {
  const result = validateOdometerCorrection({
    correctedOdometer: 900,
    reason: 'Salah ketik',
  })
  assert.deepEqual(result, {
    ok: true,
    correctedOdometer: 900,
    reason: 'Salah ketik',
  })
})

test('koreksi odometer boleh naik untuk ganti speedometer', () => {
  const result = validateOdometerCorrection({
    correctedOdometer: 50000,
    reason: '  Ganti speedometer  ',
  })
  assert.deepEqual(result, {
    ok: true,
    correctedOdometer: 50000,
    reason: 'Ganti speedometer',
  })
})

test('koreksi odometer wajib alasan dan angka bulat positif', () => {
  const noReason = validateOdometerCorrection({
    correctedOdometer: 900,
    reason: '   ',
  })
  assert.equal(noReason.ok, false)
  if (!noReason.ok) assert.match(noReason.error, /alasan/i)

  assert.equal(
    validateOdometerCorrection({ correctedOdometer: 900.5, reason: 'x' }).ok,
    false,
  )
  assert.equal(
    validateOdometerCorrection({ correctedOdometer: -5, reason: 'x' }).ok,
    false,
  )
})
