import type { Metadata } from 'next'

import { PinPad } from '@/components/auth/pin-pad'

export const metadata: Metadata = {
  title: 'Masuk · MotoLog',
}

export default function PinPage() {
  return (
    <main className="mx-auto flex min-h-dvh w-full max-w-sm flex-1 flex-col justify-center px-5 py-10">
      <div className="mb-6 text-center">
        <h1 className="text-2xl font-bold">MotoLog</h1>
        <p className="mt-1 text-base text-muted-foreground">
          Masukkan PIN 6 angka untuk membuka garasi.
        </p>
      </div>
      <PinPad />
    </main>
  )
}
