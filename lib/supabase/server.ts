import { createClient } from '@supabase/supabase-js'

import type { Database } from '@/types/database'

export function createServiceClient() {
  const key =
    process.env.SUPABASE_SERVICE_ROLE_KEY ??
    process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY ??
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY

  if (!process.env.NEXT_PUBLIC_SUPABASE_URL || !key) {
    throw new Error('Supabase URL/key belum dikonfigurasi di .env')
  }

  return createClient<Database>(process.env.NEXT_PUBLIC_SUPABASE_URL, key, {
    auth: { persistSession: false },
  })
}

export async function createServerClient() {
  return createServiceClient()
}
