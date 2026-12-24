import { createServerClient } from '@/lib/supabase/server'

const TABLES = [
  'vehicles',
  'maintenance_rules',
  'maintenance_logs',
  'maintenance_log_items',
  'fuel_logs',
  'vehicle_specs',
  'trusted_workshops',
  'vehicle_complaints',
  'tire_logs',
  'battery_logs',
] as const

export async function GET() {
  const supabase = await createServerClient()
  const entries = await Promise.all(
    TABLES.map(async (table) => {
      const { data, error } = await supabase.from(table).select('*')
      if (error) throw new Error(`${table}: ${error.message}`)
      return [table, data] as const
    }),
  )
  // shortcut: foto nota belum ikut diekspor (hanya path), lengkap di fase cadangan
  const backup = {
    app: 'MotoLog',
    version: 1,
    exportedAt: new Date().toISOString(),
    photosIncluded: false,
    data: Object.fromEntries(entries),
  }
  const stamp = backup.exportedAt.slice(0, 10)

  return new Response(JSON.stringify(backup, null, 2), {
    headers: {
      'Content-Type': 'application/json; charset=utf-8',
      'Content-Disposition': `attachment; filename="motolog-backup-${stamp}.json"`,
      'Cache-Control': 'no-store',
    },
  })
}
