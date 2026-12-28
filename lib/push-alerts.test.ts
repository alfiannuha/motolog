import assert from 'node:assert/strict'
import { test } from 'node:test'

import { planAlertStateUpdates } from './push-alerts.ts'

const vehicle = 'v1'
const rule = 'r1'

test('alert baru dikirim sekali lalu dilewati saat status sama', () => {
  const current = [{ vehicleId: vehicle, ruleId: rule, status: 'warning' as const }]

  const first = planAlertStateUpdates(current, [])
  assert.equal(first.toNotify.length, 1)

  const second = planAlertStateUpdates(current, [
    { vehicle_id: vehicle, rule_id: rule, status: 'warning' },
  ])
  assert.equal(second.toNotify.length, 0)
  assert.equal(second.stale.length, 0)
})

test('naik dari Segera ke Overdue mengirim notifikasi baru', () => {
  const current = [
    { vehicleId: vehicle, ruleId: rule, status: 'critical' as const },
  ]
  const plan = planAlertStateUpdates(current, [
    { vehicle_id: vehicle, rule_id: rule, status: 'warning' },
  ])
  assert.equal(plan.toNotify.length, 1)
  assert.equal(plan.toNotify[0].status, 'critical')
})

test('item yang sudah sehat membersihkan status tersimpan', () => {
  const plan = planAlertStateUpdates([], [
    { vehicle_id: vehicle, rule_id: rule, status: 'warning' },
  ])
  assert.equal(plan.toNotify.length, 0)
  assert.equal(plan.stale.length, 1)
})
