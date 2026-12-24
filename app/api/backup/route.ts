import { revalidatePath } from 'next/cache'

import { BACKUP_APP, BACKUP_TABLES, BACKUP_VERSION, parseBackup } from '@/lib/backup'
import type { BackupPhoto, BackupRow, BackupTable } from '@/lib/backup'
import { DOCUMENTS_BUCKET, documentsObjectPath, writeVehicleDocuments } from '@/lib/document-storage'
import { normalizeDocuments } from '@/lib/documents'
import type { VehicleDocuments } from '@/lib/documents'
import { RECEIPT_BUCKET, receiptPath } from '@/lib/receipt-storage'
import { createServerClient } from '@/lib/supabase/server'

async function exportBackup(): Promise<
  { ok: true; body: Record<string, unknown> } | { ok: false; error: string }
> {
  try {
    const supabase = await createServerClient()
    const entries = await Promise.all(
      BACKUP_TABLES.map(async (table) => {
        const { data, error } = await supabase.from(table).select('*')
        if (error) throw new Error(`${table}: ${error.message}`)
        return [table, (data ?? []) as unknown as BackupRow[]] as const
      }),
    )
    const data = Object.fromEntries(entries) as Record<BackupTable, BackupRow[]>

    const photoPaths = [
      ...new Set(
        data.maintenance_logs
          .map((log) =>
            receiptPath(
              typeof log.receipt_image_url === 'string'
                ? log.receipt_image_url
                : null,
            ),
          )
          .filter((path): path is string => Boolean(path)),
      ),
    ]
    const photos: Record<string, BackupPhoto> = {}
    for (const path of photoPaths) {
      const { data: blob } = await supabase.storage
        .from(RECEIPT_BUCKET)
        .download(path)
      if (!blob) continue
      photos[path] = {
        contentType: blob.type || 'application/octet-stream',
        base64: Buffer.from(await blob.arrayBuffer()).toString('base64'),
      }
    }

    const documents: Record<string, VehicleDocuments> = {}
    for (const vehicle of data.vehicles) {
      if (!/^[0-9a-f-]{36}$/i.test(vehicle.id)) continue
      const { data: blob } = await supabase.storage
        .from(DOCUMENTS_BUCKET)
        .download(documentsObjectPath(vehicle.id))
      if (!blob) continue
      try {
        documents[vehicle.id] = normalizeDocuments(JSON.parse(await blob.text()))
      } catch {
        // ignore corrupt document object
      }
    }

    return {
      ok: true,
      body: {
        app: BACKUP_APP,
        version: BACKUP_VERSION,
        exportedAt: new Date().toISOString(),
        photosIncluded: true,
        data,
        photos,
        documents,
      },
    }
  } catch (error) {
    return {
      ok: false,
      error: error instanceof Error ? error.message : 'Gagal mengekspor cadangan',
    }
  }
}

export async function GET() {
  const result = await exportBackup()
  if (!result.ok) {
    return Response.json({ ok: false, error: result.error }, { status: 500 })
  }
  const stamp = String(result.body.exportedAt).slice(0, 10)

  return new Response(JSON.stringify(result.body, null, 2), {
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
      'Content-Disposition': `attachment; filename="motolog-backup-${stamp}.json"`,
      'Cache-Control': 'no-store',
    },
  })
}

export async function POST(request: Request) {
  let body: unknown
  try {
    body = await request.json()
  } catch {
    return Response.json(
      { ok: false, error: 'File cadangan bukan JSON yang valid.' },
      { status: 400 },
    )
  }

  const parsed = parseBackup(body)
  if (!parsed.ok) {
    return Response.json({ ok: false, error: parsed.error }, { status: 400 })
  }

  const supabase = await createServerClient()
  const { data, photos, documents } = parsed.backup

  let rowCount = 0
  for (const table of BACKUP_TABLES) {
    const rows = data[table]
    if (rows.length === 0) continue
    // Kolom sudah disaring parseBackup, jadi payload aman untuk tabel ini.
    const { error } = await supabase
      .from(table)
      .upsert(rows as never, { onConflict: 'id' })
    if (error) {
      return Response.json(
        { ok: false, error: `Gagal memulihkan ${table}: ${error.message}` },
        { status: 500 },
      )
    }
    rowCount += rows.length
  }

  let photoCount = 0
  for (const [path, photo] of Object.entries(photos)) {
    const { error } = await supabase.storage
      .from(RECEIPT_BUCKET)
      .upload(path, Buffer.from(photo.base64, 'base64'), {
        contentType: photo.contentType,
        upsert: true,
      })
    if (error) {
      return Response.json(
        { ok: false, error: `Gagal memulihkan foto ${path}: ${error.message}` },
        { status: 500 },
      )
    }
    photoCount += 1
  }

  let documentCount = 0
  for (const [vehicleId, docs] of Object.entries(documents)) {
    const saved = await writeVehicleDocuments(supabase, vehicleId, docs)
    if (!saved.ok) {
      return Response.json({ ok: false, error: saved.error }, { status: 500 })
    }
    documentCount += 1
  }

  revalidatePath('/', 'layout')
  return Response.json({
    ok: true,
    data: { rows: rowCount, photos: photoCount, documents: documentCount },
  })
}
