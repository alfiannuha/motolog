import type { NextRequest } from 'next/server'

import { getVehicleAnalyticsReport } from '@/actions/analytics-report'
import { renderAnalyticsReportPdf } from '@/components/analytics/analytics-report-document'
import { getAuthUser } from '@/lib/supabase/auth'

export const runtime = 'nodejs'

export async function GET(
  _request: NextRequest,
  { params }: { params: Promise<{ id: string }> },
) {
  if (!(await getAuthUser())) {
    return Response.json({ error: 'Unauthorized' }, { status: 401 })
  }

  const { id } = await params

  const report = await getVehicleAnalyticsReport(id)
  if (!report) {
    return Response.json({ error: 'Kendaraan tidak ditemukan' }, { status: 404 })
  }

  const pdf = await renderAnalyticsReportPdf(report)
  const safePlate = report.vehicle.license_plate
    .replace(/[^a-zA-Z0-9]+/g, '-')
    .replace(/^-|-$/g, '')
  const stamp = report.generatedAt.slice(0, 10)
  const filename = `audit-report-${safePlate || 'vehicle'}-${stamp}.pdf`

  return new Response(new Uint8Array(pdf), {
    headers: {
      'Content-Type': 'application/pdf',
      'Content-Disposition': `attachment; filename="${filename}"`,
      'Cache-Control': 'no-store',
    },
  })
}
