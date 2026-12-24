import assert from 'node:assert/strict'
import { test } from 'node:test'

import { BACKUP_TABLES, parseBackup } from './backup.ts'

const VEHICLE_ID = '583e5d9a-623c-4269-927d-d6b782c4e034'

function legacyBackup() {
  const data: Record<string, unknown[]> = {}
  for (const table of BACKUP_TABLES) data[table] = []
  data.vehicles = [
    {
      id: VEHICLE_ID,
      name: 'Vario',
      license_plate: 'AB 1 XY',
      vehicle_type: 'motorcycle',
      kolom_asing: 'diabaikan',
    },
  ]
  return {
    app: 'MotoLog',
    version: 1,
    exportedAt: '2026-12-24T00:00:00.000Z',
    photosIncluded: false,
    data,
  }
}

test('cadangan versi lama tanpa foto dan dokumen tetap terbaca', () => {
  const result = parseBackup(legacyBackup())
  assert.equal(result.ok, true)
  if (!result.ok) return
  assert.equal(result.backup.data.vehicles.length, 1)
  assert.equal(result.backup.data.vehicles[0].id, VEHICLE_ID)
  assert.equal('kolom_asing' in result.backup.data.vehicles[0], false)
  assert.deepEqual(result.backup.photos, {})
  assert.deepEqual(result.backup.documents, {})
})

test('cadangan versi 2 membawa foto dan dokumen', () => {
  const backup = {
    ...legacyBackup(),
    version: 2,
    photosIncluded: true,
    photos: {
      [`${VEHICLE_ID}/nota.webp`]: { contentType: 'image/webp', base64: 'aGVsbG8=' },
    },
    documents: {
      [VEHICLE_ID]: {
        taxDueDate: '2027-01-07',
        plateDueDate: null,
        insuranceDueDate: '2026-12-31',
        emissionDueDate: 'rusak',
        simDueDate: '2028-05-01',
      },
    },
  }
  const result = parseBackup(backup)
  assert.equal(result.ok, true)
  if (!result.ok) return
  assert.equal(result.backup.photos[`${VEHICLE_ID}/nota.webp`].contentType, 'image/webp')
  assert.equal(result.backup.documents[VEHICLE_ID].insuranceDueDate, '2026-12-31')
  assert.equal(result.backup.documents[VEHICLE_ID].emissionDueDate, null)
})

test('cadangan rusak ditolak sebelum menyentuh database', () => {
  assert.equal(parseBackup(null).ok, false)
  assert.equal(parseBackup({ ...legacyBackup(), app: 'Lain' }).ok, false)
  assert.equal(parseBackup({ ...legacyBackup(), version: 99 }).ok, false)
  assert.equal(parseBackup({ ...legacyBackup(), data: { vehicles: 'x' } }).ok, false)
  assert.equal(
    parseBackup({ ...legacyBackup(), data: { ...legacyBackup().data, vehicles: [{}] } }).ok,
    false,
  )
  assert.equal(
    parseBackup({
      ...legacyBackup(),
      version: 2,
      photos: { '../foto.png': { contentType: 'image/png', base64: 'aGVsbG8=' } },
    }).ok,
    false,
  )
  assert.equal(
    parseBackup({
      ...legacyBackup(),
      version: 2,
      photos: { 'foto.png': { contentType: 'text/html', base64: 'aGVsbG8=' } },
    }).ok,
    false,
  )
  assert.equal(
    parseBackup({
      ...legacyBackup(),
      version: 2,
      documents: { '../x': { taxDueDate: '2027-01-07' } },
    }).ok,
    false,
  )
})
