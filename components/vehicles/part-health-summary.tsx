import { CalendarClock, TrendingDown } from 'lucide-react'

import { LogServiceQuickButton } from '@/components/logs/log-service-sheet'
import { EmptyState } from '@/components/ui/empty-state'
import { ProgressBar } from '@/components/ui/progress-bar'
import { StatusBadge, type StatusKind } from '@/components/ui/status-badge'
import { Wrench } from 'lucide-react'
import { formatKm } from '@/lib/utils'
import type { PartForecast } from '@/lib/prediction'
import type { HealthStatus, PartStatus } from '@/types'

const STATUS: Record<HealthStatus, StatusKind> = {
  healthy: 'healthy',
  warning: 'warning',
  critical: 'critical',
  unconfigured: 'unset',
}

function remainingLabel(value: number, unit: string): string {
  return value >= 0
    ? `${value.toLocaleString('id-ID')} ${unit} lagi`
    : `lewat ${Math.abs(value).toLocaleString('id-ID')} ${unit}`
}

function formatDate(value: string): string {
  return new Date(`${value.slice(0, 10)}T00:00:00`).toLocaleDateString('id-ID', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
  })
}

function countdownDays(days: number): string {
  if (days < 0) return `lewat ${Math.abs(days)} hari`
  if (days === 0) return 'hari ini'
  return `${days} hari`
}

function intervalLabel(part: PartStatus): string {
  const parts: string[] = []
  if (part.intervalKm != null) parts.push(`${part.intervalKm.toLocaleString('id-ID')} km`)
  if (part.intervalMonths != null) parts.push(`${part.intervalMonths} bulan`)
  return parts.length > 0 ? `Interval ${parts.join(' / ')}` : 'Tanpa interval'
}

export function PartHealthSummary({
  parts,
  forecasts,
  dailyKm,
  vehicleId,
  currentOdometer,
}: {
  parts: PartStatus[]
  forecasts?: Record<string, PartForecast>
  dailyKm?: number | null
  vehicleId?: string
  currentOdometer?: number
}) {
  if (parts.length === 0) {
    return (
      <EmptyState
        icon={Wrench}
        title="Belum ada aturan servis"
        description="Tambahkan komponen dan interval servis untuk kendaraan ini."
      />
    )
  }

  const usageBanner =
    forecasts && dailyKm != null ? (
      <div className="flex items-center gap-2 rounded-xl bg-muted px-3 py-2 text-base text-muted-foreground sm:col-span-2">
        <TrendingDown className="size-3.5 shrink-0" aria-hidden="true" />
        Laju tempuh terdeteksi {dailyKm.toLocaleString('id-ID', { maximumFractionDigits: 1 })} km/hari
      </div>
    ) : null

  return (
    <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
      {usageBanner}
      {parts.map((part) => {
        const status = STATUS[part.status]
        const forecast = forecasts?.[part.ruleId]
        const detail =
          part.remainingKm != null
            ? remainingLabel(part.remainingKm, 'km')
            : part.remainingDays != null
              ? remainingLabel(part.remainingDays, 'hari')
              : undefined

        return (
          <div
            key={part.ruleId}
            className="motion-rise rounded-xl border border-border bg-card p-4 text-card-foreground"
          >
            <div className="flex flex-wrap items-start justify-between gap-2">
              <div className="min-w-0">
                <p className="font-medium break-words">{part.partName}</p>
                <p className="text-base text-muted-foreground">{intervalLabel(part)}</p>
              </div>
              <StatusBadge status={status} detail={detail} />
            </div>

            {part.status !== 'unconfigured' ? (
              <ProgressBar
                value={part.percentageRemaining}
                status={status}
                label={`Sisa ${part.partName}`}
                className="mt-3"
              />
            ) : null}

            <div className="mt-2 flex flex-wrap gap-x-3 gap-y-0.5 text-base font-medium text-muted-foreground">
              {part.remainingKm != null ? (
                <span>{remainingLabel(part.remainingKm, 'km')}</span>
              ) : null}
              {part.remainingDays != null ? (
                <span>{remainingLabel(part.remainingDays, 'hari')}</span>
              ) : null}
            </div>

            <p className="mt-1 text-base text-muted-foreground">
              {part.lastServiceOdometer != null
                ? `Terakhir servis ${formatKm(part.lastServiceOdometer)}`
                : 'Belum ada riwayat servis'}
            </p>

            {forecast && forecast.dueDate ? (
              <p className="mt-1 flex items-center gap-1 text-base text-muted-foreground">
                <CalendarClock className="size-3.5" aria-hidden="true" />
                Prediksi jatuh tempo {formatDate(forecast.dueDate)}
                {forecast.daysUntilDue != null
                  ? ` (${countdownDays(forecast.daysUntilDue)})`
                  : ''}
              </p>
            ) : null}

            {vehicleId != null && currentOdometer != null ? (
              <div className="mt-3">
                <LogServiceQuickButton
                  vehicleId={vehicleId}
                  currentOdometer={currentOdometer}
                  parts={parts}
                  ruleId={part.ruleId}
                  label={part.status === 'unconfigured' ? 'Isi servis terakhir' : 'Sudah diganti'}
                  className="w-full sm:w-auto"
                />
              </div>
            ) : null}
          </div>
        )
      })}
    </div>
  )
}
