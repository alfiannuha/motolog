import type { SupabaseClient } from '@supabase/supabase-js'

import type { Database } from '@/types/database'

export const RECEIPT_BUCKET = 'receipts'
const SIGNED_URL_TTL_SECONDS = 60 * 60

// Accepts either a stored bucket path or a legacy public URL.
export function receiptPath(value: string | null | undefined): string | null {
  if (!value) return null
  if (!value.includes('://')) {
    const path = value.replace(/^\/+/, '')
    return path || null
  }
  const marker = `/${RECEIPT_BUCKET}/`
  const index = value.indexOf(marker)
  if (index < 0) return null
  const path = value.slice(index + marker.length).split('?')[0]
  return path || null
}

export async function signReceiptUrl(
  supabase: SupabaseClient<Database>,
  value: string | null | undefined,
): Promise<string | null> {
  const path = receiptPath(value)
  if (!path) return null
  const { data } = await supabase.storage
    .from(RECEIPT_BUCKET)
    .createSignedUrl(path, SIGNED_URL_TTL_SECONDS)
  return data?.signedUrl ?? null
}
