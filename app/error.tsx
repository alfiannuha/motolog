'use client'

import { RotateCcw, TriangleAlert } from 'lucide-react'

export default function ErrorPage({
  error,
  reset,
}: {
  error: Error & { digest?: string }
  reset: () => void
}) {
  return (
    <main className="motion-rise mx-auto flex w-full max-w-md flex-1 flex-col items-center justify-center gap-3 px-4 py-12 text-center">
      <TriangleAlert className="size-10 text-overdue" aria-hidden="true" />
      <h1 className="text-xl font-bold">Gagal memuat halaman</h1>
      <p className="text-base text-muted-foreground">
        Data terakhir mungkin belum tersimpan di perangkat. Periksa koneksi lalu
        coba lagi.
      </p>
      <p className="text-xs text-muted-foreground">{error.message}</p>
      <button
        type="button"
        onClick={reset}
        className="mt-2 flex min-h-12 items-center gap-2 rounded-xl bg-primary px-4 py-2.5 text-base font-medium text-primary-foreground"
      >
        <RotateCcw className="size-4" aria-hidden="true" />
        Coba lagi
      </button>
    </main>
  )
}
