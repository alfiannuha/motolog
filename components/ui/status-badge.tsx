import { CircleAlert, CircleCheck, CircleDashed, TriangleAlert } from 'lucide-react'

import { cn } from '@/lib/utils'

export type StatusKind = 'healthy' | 'warning' | 'critical' | 'unset'

const STATUS = {
  healthy: {
    label: 'Aman',
    icon: CircleCheck,
    className: 'bg-safe/15 text-safe',
  },
  warning: {
    label: 'Segera',
    icon: TriangleAlert,
    className: 'bg-due/15 text-due',
  },
  critical: {
    label: 'Overdue',
    icon: CircleAlert,
    className: 'bg-overdue/15 text-overdue',
  },
  unset: {
    label: 'Belum diatur',
    icon: CircleDashed,
    className: 'bg-muted text-muted-foreground',
  },
} as const

export function StatusBadge({
  status,
  detail,
  className,
}: {
  status: StatusKind
  detail?: string
  className?: string
}) {
  const meta = STATUS[status]
  const Icon = meta.icon

  return (
    <span
      className={cn(
        'inline-flex items-center gap-1.5 rounded-full px-2.5 py-1 text-xs font-semibold whitespace-nowrap',
        meta.className,
        className,
      )}
    >
      <Icon className="size-3.5 shrink-0" aria-hidden="true" />
      {meta.label}
      {detail ? <span className="font-medium">· {detail}</span> : null}
    </span>
  )
}
