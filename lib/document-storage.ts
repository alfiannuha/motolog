import type { SupabaseClient } from '@supabase/supabase-js'

import { normalizeDocuments } from '@/lib/documents'
import type { VehicleDocuments } from '@/lib/documents'
import type { Database } from '@/types/database'

// shortcut: dokumen disimpan sebagai JSON per kendaraan di Storage agar tidak
// perlu ubah skema; pindahkan ke tabel vehicle_documents saat migrasi schema.
export const DOCUMENTS_BUCKET = 'documents'

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

export function documentsObjectPath(vehicleId: string) {
  return `${vehicleId}.json`
}

export async function readVehicleDocuments(
  supabase: SupabaseClient<Database>,
  vehicleId: string,
): Promise<VehicleDocuments | null> {
  if (!UUID_RE.test(vehicleId)) return null
  const { data, error } = await supabase.storage
    .from(DOCUMENTS_BUCKET)
    .download(documentsObjectPath(vehicleId))
  if (error || !data) return null
  try {
    return normalizeDocuments(JSON.parse(await data.text()))
  } catch {
    return null
  }
}

export async function writeVehicleDocuments(
  supabase: SupabaseClient<Database>,
  vehicleId: string,
  documents: VehicleDocuments,
): Promise<{ ok: true } | { ok: false; error: string }> {
  if (!UUID_RE.test(vehicleId)) {
    return { ok: false, error: 'Data dokumen tidak valid' }
  }

  const upload = () =>
    supabase.storage
      .from(DOCUMENTS_BUCKET)
      .upload(documentsObjectPath(vehicleId), JSON.stringify(documents), {
        contentType: 'application/json',
        upsert: true,
      })

  let { error } = await upload()
  if (error && /not found/i.test(error.message)) {
    await supabase.storage.createBucket(DOCUMENTS_BUCKET, { public: false })
    ;({ error } = await upload())
  }

  return error
    ? { ok: false, error: `Gagal menyimpan dokumen: ${error.message}` }
    : { ok: true }
}

export async function removeVehicleDocuments(
  supabase: SupabaseClient<Database>,
  vehicleId: string,
): Promise<void> {
  if (!UUID_RE.test(vehicleId)) return
  await supabase.storage
    .from(DOCUMENTS_BUCKET)
    .remove([documentsObjectPath(vehicleId)])
}
