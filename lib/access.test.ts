import assert from 'node:assert/strict'
import { test } from 'node:test'

import {
  DEFAULT_PIN,
  accessToken,
  getAccessPin,
  isValidAccessToken,
} from './access.ts'

test('PIN default 120500 dan token hanya berlaku untuk PIN saat ini', () => {
  assert.equal(DEFAULT_PIN, '120500')
  assert.equal(getAccessPin(), DEFAULT_PIN)

  const token = accessToken(DEFAULT_PIN)
  assert.equal(isValidAccessToken(token), true)
  assert.equal(isValidAccessToken(accessToken('000000')), false)
  assert.equal(isValidAccessToken(undefined), false)
  assert.equal(isValidAccessToken(''), false)
})
