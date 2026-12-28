'use server'

import { cookies } from 'next/headers'
import { redirect } from 'next/navigation'

import {
  ACCESS_COOKIE,
  PIN_LENGTH,
  accessToken,
  getAccessPin,
} from '@/lib/access'

export async function submitPin(
  pin: string,
): Promise<{ ok: true } | { ok: false; error: string }> {
  if (
    typeof pin !== 'string' ||
    pin.length !== PIN_LENGTH ||
    !/^\d+$/.test(pin)
  ) {
    return { ok: false, error: `PIN harus ${PIN_LENGTH} angka.` }
  }
  if (pin !== getAccessPin()) {
    return { ok: false, error: 'PIN salah. Coba lagi.' }
  }

  const store = await cookies()
  store.set(ACCESS_COOKIE, accessToken(), {
    httpOnly: true,
    sameSite: 'lax',
    secure: process.env.NODE_ENV === 'production',
    path: '/',
    maxAge: 60 * 60 * 24 * 30,
  })
  return { ok: true }
}

export async function lockApp(): Promise<void> {
  const store = await cookies()
  store.delete(ACCESS_COOKIE)
  redirect('/pin')
}
