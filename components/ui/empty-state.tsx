import type { LucideIcon } from 'lucide-react'
import type { ReactNode } from 'react'

import { cn } from '@/lib/utils'

export function EmptyState({
  icon: Icon,
  illustration,
  title,
  description,
  action,
  className,
}: {
  icon?: LucideIcon
  illustration?: ReactNode
  title: string
  description?: string
  action?: ReactNode
  className?: string
}) {
  return (
    <div
      className={cn(
        'motion-rise flex flex-col items-center gap-2 rounded-2xl border border-dashed border-border px-4 py-12 text-center',
        className,
      )}
    >
      {illustration ? (
        <div className="mb-1 flex w-full justify-center">{illustration}</div>
      ) : Icon ? (
        <Icon className="size-10 text-muted-foreground" aria-hidden="true" />
      ) : null}
      <p className="text-base font-medium">{title}</p>
      {description ? (
        <p className="max-w-sm text-sm text-muted-foreground">{description}</p>
      ) : null}
      {action ? <div className="mt-2">{action}</div> : null}
    </div>
  )
}
