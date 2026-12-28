import Link from 'next/link'

import { NotFoundIllustration } from '@/components/illustrations/moto-illustrations'

export default function NotFound() {
  return (
    <main className="mx-auto flex w-full max-w-md flex-1 flex-col items-center justify-center gap-3 px-4 py-12 text-center">
      <NotFoundIllustration className="max-w-[240px]" />
      <h1 className="text-xl font-bold">Halaman tidak ditemukan</h1>
      <p className="text-base text-muted-foreground">
        Kendaraan atau halaman yang kamu cari sudah tidak ada.
      </p>
      <Link
        href="/"
        className="mt-2 flex min-h-9 items-center rounded-xl bg-primary px-3 py-1.5 text-sm font-medium text-primary-foreground"
      >
        Kembali ke Garasi
      </Link>
    </main>
  )
}
