'use server'

import { redirect } from 'next/navigation'
import { z } from 'zod'

import { allowedEmails, isAllowedEmail } from '@/lib/auth-policy'
import { createSessionClient } from '@/lib/supabase/auth'

export type LoginState = { error: string | null }

const loginSchema = z.object({
  email: z.string().trim().email('Email tidak valid'),
  password: z.string().min(1, 'Kata sandi wajib diisi'),
})

export async function login(
  _previous: LoginState,
  formData: FormData,
): Promise<LoginState> {
  const parsed = loginSchema.safeParse({
    email: formData.get('email'),
    password: formData.get('password'),
  })
  if (!parsed.success) {
    return { error: parsed.error.issues[0].message }
  }

  if (allowedEmails().length === 0) {
    return { error: 'Login belum dikonfigurasi: AUTH_ALLOWED_EMAIL belum diisi di server.' }
  }
  if (!isAllowedEmail(parsed.data.email)) {
    return { error: 'Email ini tidak diizinkan untuk masuk.' }
  }

  let supabase: Awaited<ReturnType<typeof createSessionClient>>
  try {
    supabase = await createSessionClient()
  } catch {
    return { error: 'Supabase belum dikonfigurasi di server.' }
  }

  const { data, error } = await supabase.auth.signInWithPassword(parsed.data)
  if (error || !data.user) {
    return { error: 'Email atau kata sandi salah.' }
  }
  if (!isAllowedEmail(data.user.email)) {
    await supabase.auth.signOut()
    return { error: 'Email ini tidak diizinkan untuk masuk.' }
  }

  redirect('/')
}

export async function logout() {
  const supabase = await createSessionClient()
  await supabase.auth.signOut()
  redirect('/login')
}
