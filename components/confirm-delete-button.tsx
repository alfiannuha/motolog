'use client'

import { Loader2, Trash2 } from 'lucide-react'
import { useRouter } from 'next/navigation'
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
import { useToast } from '@/components/ui/toast'

type SimpleResult<T> =
  | { ok: true; data: T }
  | { ok: false; error: string; requiresConfirmation?: boolean }

export function ConfirmDeleteButton({
  title,
  description,
  onConfirm,
  undo,
  successMessage = 'Data dihapus.',
  label = 'Hapus',
  className,
}: {
  title: string
  description: string
  onConfirm: () => Promise<SimpleResult<unknown>>
  undo?: (data: unknown) => Promise<SimpleResult<unknown>>
  successMessage?: string
  label?: string
  className?: string
}) {
  const toast = useToast()
  const router = useRouter()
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
      try {
        const result = await onConfirm()
        if (!result.ok) {
          setError(result.error ?? 'Gagal menghapus data')
          return
        }
        setOpen(false)
        router.refresh()
        toast({
          message: successMessage,
          action: undo
            ? {
                label: 'Urungkan',
                onClick: async () => {
                  try {
                    const restored = await undo(result.data)
                    if (restored.ok) {
                      toast({ message: 'Penghapusan dibatalkan.' })
                      router.refresh()
                    } else {
                      toast({ message: restored.error, kind: 'error' })
                    }
                  } catch {
                    toast({
                      message: 'Tidak dapat terhubung. Coba lagi.',
                      kind: 'error',
                    })
                  }
                },
              }
            : undefined,
        })
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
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
            'inline-flex min-h-12 min-w-12 items-center justify-center rounded-lg border border-border p-1.5 text-muted-foreground hover:bg-muted disabled:opacity-50  hover:bg-muted'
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
