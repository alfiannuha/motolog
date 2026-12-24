import assert from 'node:assert/strict'
import { test } from 'node:test'

import {
  OUTBOX_KEY,
  addOutboxEntry,
  newOutboxEntry,
  parseOutbox,
  readOutbox,
  removeOutboxEntry,
} from './outbox.ts'
import type { StorageLike } from './outbox.ts'

function memoryStorage(): StorageLike & { data: Map<string, string> } {
  const data = new Map<string, string>()
  return {
    data,
    getItem: (key) => data.get(key) ?? null,
    setItem: (key, value) => {
      data.set(key, value)
    },
  }
}

const odometer = newOutboxEntry('odometer', {
  vehicleId: 'v1',
  label: 'Update km',
  payload: { odometer: 1234 },
})

test('antrean kosong untuk data mentah null atau rusak', () => {
  assert.deepEqual(parseOutbox(null), [])
  assert.deepEqual(parseOutbox('bukan json'), [])
  assert.deepEqual(parseOutbox('{"x":1}'), [])
})

test('entri ditambah, dibaca, lalu dihapus', () => {
  const storage = memoryStorage()
  assert.equal(addOutboxEntry(storage, odometer), true)
  assert.equal(readOutbox(storage).length, 1)
  assert.equal(readOutbox(storage)[0].kind, 'odometer')

  assert.equal(removeOutboxEntry(storage, odometer.id), true)
  assert.equal(readOutbox(storage).length, 0)
  assert.equal(removeOutboxEntry(storage, 'tidak-ada'), false)
})

test('entri tidak dikenal diabaikan saat dibaca', () => {
  const raw = JSON.stringify([
    odometer,
    { id: 'x', kind: 'aneh', vehicleId: 'v', label: 'x', createdAt: 1, payload: {} },
  ])
  assert.equal(parseOutbox(raw).length, 1)
})

test('penyimpanan penuh mengembalikan false tanpa melempar', () => {
  const full: StorageLike = {
    getItem: () => null,
    setItem: () => {
      throw new Error('QuotaExceededError')
    },
  }
  assert.equal(addOutboxEntry(full, odometer), false)
  assert.equal(OUTBOX_KEY, 'motolog-outbox-v1')
})
