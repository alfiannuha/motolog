import assert from 'node:assert/strict'
import { test } from 'node:test'

import { documentsFromVehicle, emptyDocuments, normalizeDocuments } from './documents.ts'

test('dokumen kosong berisi semua tanggal null', () => {
  assert.deepEqual(normalizeDocuments(null), emptyDocuments())
  assert.deepEqual(normalizeDocuments('rusak'), emptyDocuments())
})

test('tanggal tidak valid atau tanggal mustahil dibuang', () => {
  const docs = normalizeDocuments({
    taxDueDate: '2027-01-07',
    plateDueDate: '2029-02-01',
    insuranceDueDate: '2026-13-01',
    emissionDueDate: '2026-02-31',
    simDueDate: 'besok',
  })
  assert.equal(docs.taxDueDate, '2027-01-07')
  assert.equal(docs.plateDueDate, '2029-02-01')
  assert.equal(docs.insuranceDueDate, null)
  assert.equal(docs.emissionDueDate, null)
  assert.equal(docs.simDueDate, null)
})

test('dokumen lama mewarisi pajak dan plat dari kendaraan', () => {
  assert.deepEqual(
    documentsFromVehicle({ tax_due_date: '2027-01-07', plate_due_date: null }),
    {
      taxDueDate: '2027-01-07',
      plateDueDate: null,
      insuranceDueDate: null,
      emissionDueDate: null,
      simDueDate: null,
    },
  )
})
