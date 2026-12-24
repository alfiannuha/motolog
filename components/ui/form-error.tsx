'use client'

import { RotateCcw } from 'lucide-react'

export function FormError({
  message,
  onRetry,
}: {
  message: string
  onRetry?: () => void
}) {
  return (
    <div
      role="alert"
      className="flex flex-wrap items-center justify-between gap-2 rounded-xl bg-overdue/10 px-3 py-2 text-base text-overdue"
    >
      <span className="min-w-0 break-words">{message}</span>
      {onRetry ? (
        <button
          type="button"
          onClick={onRetry}
          className="flex min-h-10 shrink-0 items-center gap-1 rounded-lg border border-overdue/40 px-3 py-1.5 text-sm font-medium hover:bg-overdue/10"
        >
          <RotateCcw className="size-3.5" aria-hidden="true" />
          Coba lagi
        </button>
      ) : null}
    </div>
  )
}
