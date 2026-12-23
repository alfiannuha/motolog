import assert from 'node:assert/strict'
import { test } from 'node:test'

import { calculatePartStatus, sortByUrgency } from './maintenance-health.ts'
import type { HealthRuleInput } from './maintenance-health.ts'

const NOW = new Date(2026, 8, 11)

function rule(overrides: Partial<HealthRuleInput> = {}): HealthRuleInput {
  return {
    ruleId: 'r1',
    partName: 'Oli Mesin',
    intervalKm: 2000,
    intervalMonths: 2,
    lastServiceOdometer: 1000,
    lastServiceDate: '2026-09-11',
    ...overrides,
  }
}

test('km: tepat 500 km sisa masih Segera, 501 km sudah Aman', () => {
  const at500 = calculatePartStatus(rule(), 2500, NOW)
  assert.equal(at500.remainingKm, 500)
  assert.equal(at500.status, 'warning')

  const at501 = calculatePartStatus(rule(), 2499, NOW)
  assert.equal(at501.remainingKm, 501)
  assert.equal(at501.status, 'healthy')
})

test('hari: tepat 14 hari masih Segera, 15 hari sudah Aman', () => {
  const timeOnly = rule({
    intervalKm: null,
    intervalMonths: 1,
    lastServiceDate: '2026-09-01',
  })
  const at14 = calculatePartStatus(timeOnly, 99999, new Date(2026, 8, 17))
  assert.equal(at14.remainingDays, 14)
  assert.equal(at14.status, 'warning')

  const at15 = calculatePartStatus(timeOnly, 99999, new Date(2026, 8, 16))
  assert.equal(at15.remainingDays, 15)
  assert.equal(at15.status, 'healthy')
})

test('sisa 0 km atau 0 hari adalah Overdue', () => {
  const kmDue = calculatePartStatus(rule(), 3000, NOW)
  assert.equal(kmDue.remainingKm, 0)
  assert.equal(kmDue.status, 'critical')

  const timeOnly = rule({
    intervalKm: null,
    intervalMonths: 1,
    lastServiceDate: '2026-09-01',
  })
  const daysDue = calculatePartStatus(timeOnly, 99999, new Date(2026, 9, 1))
  assert.equal(daysDue.remainingDays, 0)
  assert.equal(daysDue.status, 'critical')
})

test('overdue negatif tetap critical dan persentase tidak minus', () => {
  const overdue = calculatePartStatus(rule(), 3500, NOW)
  assert.equal(overdue.remainingKm, -500)
  assert.equal(overdue.status, 'critical')
  assert.equal(overdue.percentageRemaining, 0)
})

test('tanpa riwayat service atau tanpa interval = Belum diatur', () => {
  const noKmHistory = calculatePartStatus(
    rule({ lastServiceOdometer: null, intervalMonths: null }),
    5000,
    NOW,
  )
  assert.equal(noKmHistory.status, 'unconfigured')
  assert.equal(noKmHistory.remainingKm, null)
  assert.equal(noKmHistory.percentageRemaining, 0)

  const noDateHistory = calculatePartStatus(
    rule({ lastServiceDate: null, intervalKm: null }),
    5000,
    NOW,
  )
  assert.equal(noDateHistory.status, 'unconfigured')
  assert.equal(noDateHistory.remainingDays, null)

  const noBothHistory = calculatePartStatus(
    rule({ lastServiceOdometer: null, lastServiceDate: null }),
    5000,
    NOW,
  )
  assert.equal(noBothHistory.status, 'unconfigured')

  const noIntervals = calculatePartStatus(
    rule({ intervalKm: null, intervalMonths: null }),
    5000,
    NOW,
  )
  assert.equal(noIntervals.status, 'unconfigured')
  assert.equal(noIntervals.percentageRemaining, 0)
})

test('dimensi tanpa riwayat diabaikan jika dimensi lain lengkap', () => {
  const partial = calculatePartStatus(
    rule({ lastServiceDate: null }),
    2500,
    NOW,
  )
  assert.equal(partial.remainingDays, null)
  assert.equal(partial.remainingKm, 500)
  assert.equal(partial.status, 'warning')
})

test('akhir bulan: 31 Jan + 1 bulan = 28 Feb (bukan 3 Mar)', () => {
  const endOfMonth = rule({
    intervalKm: null,
    intervalMonths: 1,
    lastServiceDate: '2026-01-31',
    lastServiceOdometer: 0,
  })

  const at14 = calculatePartStatus(endOfMonth, 5000, new Date(2026, 1, 14))
  assert.equal(at14.remainingDays, 14)
  assert.equal(at14.status, 'warning')

  const at15 = calculatePartStatus(endOfMonth, 5000, new Date(2026, 1, 13))
  assert.equal(at15.remainingDays, 15)
  assert.equal(at15.status, 'healthy')

  const due = calculatePartStatus(endOfMonth, 5000, new Date(2026, 1, 28))
  assert.equal(due.remainingDays, 0)
  assert.equal(due.status, 'critical')
})

test('akhir bulan kabisat: 31 Jan 2024 + 1 bulan = 29 Feb 2024', () => {
  const leap = rule({
    intervalKm: null,
    intervalMonths: 1,
    lastServiceDate: '2024-01-31',
    lastServiceOdometer: 0,
  })
  const at14 = calculatePartStatus(leap, 5000, new Date(2024, 1, 15))
  assert.equal(at14.remainingDays, 14)
  assert.equal(at14.status, 'warning')

  const due = calculatePartStatus(leap, 5000, new Date(2024, 1, 29))
  assert.equal(due.remainingDays, 0)
  assert.equal(due.status, 'critical')
})

test('akhir bulan 30 hari: 31 Mar + 1 bulan = 30 Apr', () => {
  const april = rule({
    intervalKm: null,
    intervalMonths: 1,
    lastServiceDate: '2026-03-31',
    lastServiceOdometer: 0,
  })
  const at14 = calculatePartStatus(april, 5000, new Date(2026, 3, 16))
  assert.equal(at14.remainingDays, 14)
})

test('persentase mengikuti dimensi yang tersisa paling sedikit', () => {
  const status = calculatePartStatus(rule(), 1500, NOW)
  assert.equal(status.percentageRemaining, 75)
})

test('urutan urgensi: overdue, segera, aman, belum diatur', () => {
  const sorted = sortByUrgency([
    calculatePartStatus(rule({ ruleId: 'healthy' }), 1500, NOW),
    calculatePartStatus(rule({ ruleId: 'critical' }), 3500, NOW),
    calculatePartStatus(rule({ ruleId: 'warning' }), 2700, NOW),
    calculatePartStatus(
      rule({ ruleId: 'unset', intervalKm: null, intervalMonths: null }),
      1500,
      NOW,
    ),
  ])
  assert.deepEqual(
    sorted.map((part) => part.ruleId),
    ['critical', 'warning', 'healthy', 'unset'],
  )
})
