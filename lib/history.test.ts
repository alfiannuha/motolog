import assert from 'node:assert/strict'
import { test } from 'node:test'

import { filterHistory, historyYears, paginateHistory } from './history.ts'
import type { HistoryLogLike } from './history.ts'

function log(date: string, types: string[]): HistoryLogLike & { id: string } {
  return {
    id: `${date}-${types.join(',')}`,
    service_date: date,
    maintenance_log_items: types.map((item_type) => ({ item_type })),
  }
}

const LOGS = [
  log('2026-09-01', ['part']),
  log('2025-12-10', ['service_fee']),
  log('2025-01-05', ['part', 'service_fee']),
]

test('daftar tahun unik urut terbaru', () => {
  assert.deepEqual(historyYears(LOGS), [2026, 2025])
  assert.deepEqual(historyYears([]), [])
})

test('filter jenis dan tahun digabung', () => {
  assert.equal(filterHistory(LOGS, { type: 'all', year: 'all' }).length, 3)
  assert.equal(filterHistory(LOGS, { type: 'all', year: 2025 }).length, 2)
  assert.equal(filterHistory(LOGS, { type: 'part', year: 2025 }).length, 1)
  assert.equal(filterHistory(LOGS, { type: 'service_fee', year: 2025 }).length, 2)
  assert.equal(filterHistory(LOGS, { type: 'part', year: 2024 }).length, 0)
})

test('muat bertahap menyisakan sisa', () => {
  const items = Array.from({ length: 25 }, (_, index) => index)
  const first = paginateHistory(items, 20)
  assert.equal(first.visible.length, 20)
  assert.equal(first.remaining, 5)
  const second = paginateHistory(items, 40)
  assert.equal(second.visible.length, 25)
  assert.equal(second.remaining, 0)
  assert.equal(paginateHistory(items, 0).remaining, 25)
})
