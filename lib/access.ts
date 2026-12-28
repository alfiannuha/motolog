import { createHmac, timingSafeEqual } from 'node:crypto'

export const ACCESS_COOKIE = 'motolog_access'
export const PIN_LENGTH = 6
export const DEFAULT_PIN = '120500'

export function getAccessPin(): string {
  return process.env.ACCESS_PIN?.trim() || DEFAULT_PIN
}

export function accessToken(pin = getAccessPin()): string {
  return createHmac('sha256', pin).update('motolog-access-v1').digest('hex')
}

export function isValidAccessToken(value: string | undefined): boolean {
  if (!value) return false
  const actual = Buffer.from(value)
  const expected = Buffer.from(accessToken())
  return actual.length === expected.length && timingSafeEqual(actual, expected)
}
