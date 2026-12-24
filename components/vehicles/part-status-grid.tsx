import { StatusBadge, type StatusKind } from '@/components/ui/status-badge'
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

export function PartStatusGrid({ parts }: { parts: PartStatus[] }) {
  return (
    <div className="grid grid-cols-1 gap-3 sm:grid-cols-2 lg:grid-cols-3">
      {parts.map((part) => (
        <div
          key={part.ruleId}
          className="motion-rise flex flex-col gap-2 rounded-xl border border-border bg-card p-3 text-card-foreground"
        >
          <p className="text-base font-medium break-words">{part.partName}</p>
          <StatusBadge status={STATUS[part.status]} className="self-start" />
          <div className="flex flex-col text-xs text-muted-foreground">
            {part.remainingKm != null ? (
              <span>{remainingLabel(part.remainingKm, 'km')}</span>
            ) : null}
            {part.remainingDays != null ? (
              <span>{remainingLabel(part.remainingDays, 'hari')}</span>
            ) : null}
            {part.status === 'unconfigured' ? <span>Belum ada riwayat</span> : null}
          </div>
        </div>
      ))}
    </div>
  )
}
