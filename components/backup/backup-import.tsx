'use client'

import { CheckCircle2, Loader2, Upload } from 'lucide-react'
import { useRouter } from 'next/navigation'
import { useRef, useState } from 'react'

import {
  AlertDialog,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
} from '@/components/ui/alert-dialog'
import { FormError } from '@/components/ui/form-error'

type ImportResponse = {
  ok?: boolean
  error?: string
  data?: { rows: number; photos: number; documents: number }
}

export function BackupImport() {
  const router = useRouter()
  const inputRef = useRef<HTMLInputElement>(null)
  const [file, setFile] = useState<File | null>(null)
  const [open, setOpen] = useState(false)
  const [pending, setPending] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [success, setSuccess] = useState<string | null>(null)

  function pick(next: File | null) {
    setError(null)
    setSuccess(null)
    setFile(next)
  }

  function askRestore() {
    if (!file) {
      setError('Pilih file cadangan dulu.')
      return
    }
    setError(null)
    setOpen(true)
  }

  async function restore() {
    if (!file || pending) return
    setOpen(false)
    setPending(true)
    setError(null)
    setSuccess(null)
    try {
      const response = await fetch('/api/backup', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: await file.text(),
      })
      const body = (await response.json().catch(() => null)) as ImportResponse | null
      if (!response.ok || !body?.ok || !body.data) {
        setError(body?.error ?? 'Gagal memulihkan cadangan.')
        return
      }
      if (inputRef.current) inputRef.current.value = ''
      setFile(null)
      setSuccess(
        `Cadangan dipulihkan: ${body.data.rows} catatan, ${body.data.photos} foto, ${body.data.documents} dokumen.`,
      )
      router.refresh()
    } catch {
      setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
    } finally {
      setPending(false)
    }
  }

  return (
    <div className="mt-5 grid grid-cols-1 gap-3 border-t border-border pt-5">
      <label className="grid grid-cols-1 gap-1 text-base">
        Impor cadangan (.json)
        <input
          ref={inputRef}
          type="file"
          accept="application/json,.json"
          onChange={(event) => pick(event.target.files?.[0] ?? null)}
          disabled={pending}
          className="w-full text-base file:mr-3 file:rounded-lg file:border-0 file:bg-muted file:px-3 file:py-2 file:text-base"
        />
        <span className="text-xs text-muted-foreground">
          {file
            ? `${file.name} · ${Math.max(1, Math.ceil(file.size / 1024))} KB`
            : 'Termasuk foto nota dan dokumen kendaraan dari file ekspor.'}
        </span>
      </label>

      <button
        type="button"
        onClick={askRestore}
        disabled={pending}
        className="inline-flex min-h-12 items-center justify-center gap-2 rounded-xl border border-border px-4 py-2.5 text-base font-medium hover:bg-muted disabled:opacity-60"
      >
        {pending ? (
          <Loader2 className="size-4 animate-spin" aria-hidden="true" />
        ) : (
          <Upload className="size-4" aria-hidden="true" />
        )}
        {pending ? 'Memulihkan...' : 'Impor cadangan'}
      </button>

      {error ? <FormError message={error} onRetry={() => void restore()} /> : null}
      {success ? (
        <p
          role="status"
          className="flex items-center gap-2 rounded-xl border border-safe/30 bg-safe/10 px-4 py-3 text-base text-safe"
        >
          <CheckCircle2 className="size-4 shrink-0" aria-hidden="true" />
          {success}
        </p>
      ) : null}

      <AlertDialog open={open} onOpenChange={(next) => !pending && setOpen(next)}>
        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogTitle>Pulihkan cadangan?</AlertDialogTitle>
            <AlertDialogDescription>
              Data dengan ID yang sama akan ditimpa, catatan yang belum ada akan
              ditambahkan. Data lain di aplikasi tidak dihapus. File:{' '}
              <strong>{file?.name}</strong>
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel disabled={pending}>Batal</AlertDialogCancel>
            <button
              type="button"
              onClick={() => void restore()}
              disabled={pending}
              className="inline-flex min-h-12 items-center justify-center gap-2 rounded-xl bg-primary px-4 py-2.5 text-base font-medium text-primary-foreground disabled:opacity-50"
            >
              {pending ? <Loader2 className="size-4 animate-spin" /> : null}
              Pulihkan
            </button>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </div>
  )
}
