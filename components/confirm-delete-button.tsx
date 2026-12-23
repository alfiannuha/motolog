'use client'

import { Loader2, Trash2 } from 'lucide-react'
import { useState, useTransition } from 'react'

import {
  AlertDialog,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
  AlertDialogTrigger,
} from '@/components/ui/alert-dialog'

export function ConfirmDeleteButton({
  title,
  description,
  onConfirm,
  label = 'Hapus',
  className,
}: {
  title: string
  description: string
  onConfirm: () => Promise<{ ok: boolean; error?: string }>
  label?: string
  className?: string
}) {
  const [open, setOpen] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()

  function changeOpen(next: boolean) {
    if (pending) return
    setOpen(next)
    if (!next) setError(null)
  }

  function confirm() {
    startTransition(async () => {
      const result = await onConfirm()
      if (result.ok) setOpen(false)
      else setError(result.error ?? 'Gagal menghapus data')
    })
  }

  return (
    <AlertDialog open={open} onOpenChange={changeOpen}>
      <AlertDialogTrigger asChild>
        <button
          type="button"
          aria-label={label}
          title={label}
          className={
            className ??
            'rounded-lg border border-border p-1.5 text-muted-foreground hover:bg-muted disabled:opacity-50  hover:bg-muted'
          }
        >
          <Trash2 className="size-3.5" />
        </button>
      </AlertDialogTrigger>

      <AlertDialogContent>
        <AlertDialogHeader>
          <AlertDialogTitle>{title}</AlertDialogTitle>
          <AlertDialogDescription>{description}</AlertDialogDescription>
        </AlertDialogHeader>

        {error ? <p className="text-base text-overdue">{error}</p> : null}

        <AlertDialogFooter>
          <AlertDialogCancel disabled={pending}>Batal</AlertDialogCancel>
          <button
            type="button"
            onClick={confirm}
            disabled={pending}
            className="inline-flex min-h-12 items-center justify-center gap-1.5 rounded-xl bg-overdue px-4 py-2.5 text-base font-medium text-background hover:opacity-90 disabled:opacity-50"
          >
            {pending ? (
              <Loader2 className="size-4 animate-spin" />
            ) : (
              <Trash2 className="size-4" />
            )}
            Hapus
          </button>
        </AlertDialogFooter>
      </AlertDialogContent>
    </AlertDialog>
  )
}
