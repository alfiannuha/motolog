import assert from 'node:assert/strict'
import { test } from 'node:test'

import { buildPreServiceBrief } from './checklist.ts'
import type { PartStatus } from './maintenance-health.ts'

function part(
  ruleId: string,
  status: PartStatus['status'],
  percentageRemaining = 50,
): PartStatus {
  return {
    ruleId,
    partName: ruleId,
    intervalKm: 2000,
    intervalMonths: null,
    lastServiceOdometer: 1000,
    lastServiceDate: '2026-09-11',
    status,
    remainingKm: 800,
    remainingDays: null,
    percentageRemaining,
  }
}

test('brief hanya memuat komponen Overdue dan Segera', () => {
  const brief = buildPreServiceBrief(
    [
      part('Belum diatur', 'unconfigured', 0),
      part('Aman', 'healthy', 80),
      part('Segera', 'warning', 20),
      part('Overdue', 'critical', 0),
    ],
    [],
  )

  assert.deepEqual(
    brief.parts.map((item) => item.partName),
    ['Overdue', 'Segera'],
  )
  assert.equal(brief.hasUrgent, true)

  const empty = buildPreServiceBrief(
    [part('Belum diatur', 'unconfigured', 0)],
    [],
  )
  assert.equal(empty.parts.length, 0)
  assert.equal(empty.hasUrgent, false)
})
