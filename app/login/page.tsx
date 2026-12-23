import { redirect } from 'next/navigation'

import { LoginForm } from '@/components/auth/login-form'
import { getAuthUser } from '@/lib/supabase/auth'

export const metadata = {
  title: 'Masuk · MotoLog',
}

export default async function LoginPage() {
  if (await getAuthUser()) redirect('/')

  return (
    <main className="mx-auto flex w-full max-w-sm flex-1 flex-col justify-center px-4 py-12">
      <h1 className="text-2xl font-bold">MotoLog</h1>
      <p className="mt-1 text-base text-muted-foreground">
        Masuk untuk membuka data kendaraanmu.
      </p>
      <LoginForm />
    </main>
  )
}
