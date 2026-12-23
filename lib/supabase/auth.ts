import { createServerClient } from '@supabase/ssr'
import type { User } from '@supabase/supabase-js'
import { cookies } from 'next/headers'
import { redirect } from 'next/navigation'
import { cache } from 'react'

import { isAllowedEmail } from '@/lib/auth-policy'
import type { Database } from '@/types/database'

export function supabasePublicConfig() {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL
  const key =
    process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY ??
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY
  if (!url || !key) {
    throw new Error('Supabase URL/key belum dikonfigurasi di .env')
  }
  return { url, key }
}

export async function createSessionClient() {
  const { url, key } = supabasePublicConfig()
  const cookieStore = await cookies()

  return createServerClient<Database>(url, key, {
    cookies: {
      getAll: () => cookieStore.getAll(),
      setAll: (cookiesToSet) => {
        try {
          for (const { name, value, options } of cookiesToSet) {
            cookieStore.set(name, value, options)
          }
        } catch {
          // Server Components cannot set cookies; proxy.ts refreshes the session.
        }
      },
    },
  })
}

export const getAuthUser = cache(async (): Promise<User | null> => {
  try {
    const supabase = await createSessionClient()
    const { data, error } = await supabase.auth.getUser()
    if (error || !data.user) return null
    return isAllowedEmail(data.user.email) ? data.user : null
  } catch {
    return null
  }
})

export async function requireUser(): Promise<User> {
  const user = await getAuthUser()
  if (!user) redirect('/login')
  return user
}
