import assert from 'node:assert/strict'
import { test } from 'node:test'

import {
  daysUntil,
  estimateDailyKm,
  forecastPart,
  getLegalStatus,
} from './prediction.ts'

const NOW = new Date(2026, 8, 11)

test('daysUntil menghitung maju, mundur, dan hari ini', () => {
  assert.equal(daysUntil('2026-09-21', NOW), 10)
  assert.equal(daysUntil('2026-09-01', NOW), -10)
  assert.equal(daysUntil('2026-09-11', NOW), 0)
})

test('status legal: batas 30 hari', () => {
  assert.equal(getLegalStatus(null, NOW), null)
  assert.equal(getLegalStatus('2026-10-11', NOW)?.status, 'warning')
  assert.equal(getLegalStatus('2026-10-11', NOW)?.daysRemaining, 30)
  assert.equal(getLegalStatus('2026-10-12', NOW)?.status, 'healthy')
  assert.equal(getLegalStatus('2026-09-11', NOW)?.status, 'critical')
  assert.equal(getLegalStatus('2026-01-01', NOW)?.status, 'critical')
})

test('estimasi harian butuh minimal 2 catatan', () => {
  assert.equal(estimateDailyKm([], NOW), null)
  assert.equal(
    estimateDailyKm([{ date: '2026-09-01', odometer: 1000 }], NOW),
    null,
  )
})

test('estimasi harian dari 90 hari terakhir, catatan tidak terurut', () => {
  assert.equal(
    estimateDailyKm(
      [
        { date: '2026-09-11', odometer: 1300 },
        { date: '2026-09-01', odometer: 1000 },
      ],
      NOW,
    ),
    30,
  )
})

test('rentang catatan minimal 7 hari', () => {
  assert.equal(
    estimateDailyKm(
      [
        { date: '2026-09-01', odometer: 1000 },
        { date: '2026-09-07', odometer: 1300 },
      ],
      NOW,
    ),
    null,
  )
  assert.equal(
    estimateDailyKm(
      [
        { date: '2026-09-01', odometer: 1000 },
        { date: '2026-09-08', odometer: 1700 },
      ],
      NOW,
    ),
    100,
  )
})

test('catatan lebih tua dari 90 hari diabaikan', () => {
  assert.equal(
    estimateDailyKm(
      [
        { date: '2026-06-12', odometer: 1000 },
        { date: '2026-09-01', odometer: 2000 },
      ],
      NOW,
    ),
    null,
  )
  const boundary = estimateDailyKm(
    [
      { date: '2026-06-13', odometer: 1000 },
      { date: '2026-06-20', odometer: 1700 },
    ],
    NOW,
  )
  assert.equal(boundary, 100)
})

test('catatan bertanggal masa depan diabaikan', () => {
  assert.equal(
    estimateDailyKm(
      [
        { date: '2026-09-20', odometer: 1000 },
        { date: '2026-09-30', odometer: 1900 },
      ],
      NOW,
    ),
    null,
  )
})

test('jarak nol atau negatif tidak menghasilkan estimasi', () => {
  assert.equal(
    estimateDailyKm(
      [
        { date: '2026-09-01', odometer: 1000 },
        { date: '2026-09-11', odometer: 1000 },
      ],
      NOW,
    ),
    null,
  )
  assert.equal(
    estimateDailyKm(
      [
        { date: '2026-09-01', odometer: 1000 },
        { date: '2026-09-11', odometer: 900 },
      ],
      NOW,
    ),
    null,
  )
})

test('perkiraan jatuh tempo dari km', () => {
  const forecast = forecastPart(
    { remainingKm: 300, remainingDays: null },
    30,
    NOW,
  )
  assert.equal(forecast.daysUntilDue, 10)
  assert.equal(forecast.dueDate, '2026-09-21')
  assert.equal(forecast.limitingFactor, 'km')

  const floored = forecastPart(
    { remainingKm: 500, remainingDays: null },
    30,
    NOW,
  )
  assert.equal(floored.daysUntilDue, 16)
})

test('perkiraan jatuh tempo memilih faktor yang lebih cepat', () => {
  const forecast = forecastPart(
    { remainingKm: 5000, remainingDays: 5 },
    30,
    NOW,
  )
  assert.equal(forecast.limitingFactor, 'time')
  assert.equal(forecast.daysUntilDue, 5)
  assert.equal(forecast.dueDate, '2026-09-16')
})

test('perkiraan jatuh tempo akhir bulan dan overdue', () => {
  const acrossMonth = forecastPart(
    { remainingKm: 300, remainingDays: null },
    30,
    new Date(2026, 0, 25),
  )
  assert.equal(acrossMonth.dueDate, '2026-02-04')

  const overdue = forecastPart(
    { remainingKm: -30, remainingDays: null },
    30,
    NOW,
  )
  assert.equal(overdue.daysUntilDue, -1)
  assert.equal(overdue.dueDate, '2026-09-10')
})

test('tanpa rata-rata harian, faktor km tidak diperkirakan', () => {
  const timeOnly = forecastPart(
    { remainingKm: 300, remainingDays: 4 },
    null,
    NOW,
  )
  assert.equal(timeOnly.limitingFactor, 'time')
  assert.equal(timeOnly.daysUntilDue, 4)

  const kmOnly = forecastPart(
    { remainingKm: 300, remainingDays: null },
    null,
    NOW,
  )
  assert.equal(kmOnly.dueDate, null)
  assert.equal(kmOnly.daysUntilDue, null)
  assert.equal(kmOnly.limitingFactor, null)
})

test('batas nol dan tanpa kendala', () => {
  const zeroSpeed = forecastPart(
    { remainingKm: 300, remainingDays: null },
    0,
    NOW,
  )
  assert.equal(zeroSpeed.dueDate, null)

  const none = forecastPart({ remainingKm: null, remainingDays: null }, 30, NOW)
  assert.equal(none.dueDate, null)
})
