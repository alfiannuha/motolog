import { FileQuestion } from 'lucide-react'
import Link from 'next/link'

export default function NotFound() {
  return (
    <main className="mx-auto flex w-full max-w-md flex-1 flex-col items-center justify-center gap-3 px-4 py-12 text-center">
      <FileQuestion className="size-10 text-muted-foreground" aria-hidden="true" />
      <h1 className="text-xl font-bold">Halaman tidak ditemukan</h1>
      <p className="text-base text-muted-foreground">
        Kendaraan atau halaman yang kamu cari sudah tidak ada.
      </p>
      <Link
        href="/"
        className="mt-2 flex min-h-12 items-center rounded-xl bg-primary px-4 py-2.5 text-base font-medium text-primary-foreground"
      >
        Kembali ke Garasi
      </Link>
    </main>
  )
}
