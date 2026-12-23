import type { StatusKind } from '@/components/ui/status-badge'
import { cn } from '@/lib/utils'

const FILL: Record<StatusKind, string> = {
  healthy: 'bg-safe',
  warning: 'bg-due',
  critical: 'bg-overdue',
  unset: 'bg-unset/40',
}

export function ProgressBar({
  value,
  status = 'healthy',
  className,
  label,
}: {
  value: number
  status?: StatusKind
  className?: string
  label?: string
}) {
  const clamped = Math.max(0, Math.min(100, Math.round(value)))

  return (
    <div
      role="progressbar"
      aria-label={label}
      aria-valuemin={0}
      aria-valuemax={100}
      aria-valuenow={clamped}
      className={cn('h-2 w-full overflow-hidden rounded-full bg-muted', className)}
    >
      <div
        className={cn('h-full rounded-full transition-[width] duration-200', FILL[status])}
        style={{ width: `${clamped}%` }}
      />
    </div>
  )
}
