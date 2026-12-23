'use client'

import { Loader2 } from 'lucide-react'
import { useActionState } from 'react'

import { login, type LoginState } from '@/actions/auth'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'

const initial: LoginState = { error: null }

export function LoginForm() {
  const [state, action, pending] = useActionState(login, initial)

  return (
    <form action={action} className="mt-6 grid grid-cols-1 gap-4">
      <label className="grid grid-cols-1 gap-1 text-base">
        Email
        <Input name="email" type="email" required autoComplete="email" />
      </label>
      <label className="grid grid-cols-1 gap-1 text-base">
        Kata sandi
        <Input name="password" type="password" required autoComplete="current-password" />
      </label>

      {state.error ? (
        <p role="alert" className="text-base text-overdue">
          {state.error}
        </p>
      ) : null}

      <Button type="submit" disabled={pending}>
        {pending ? <Loader2 className="size-4 animate-spin" /> : null}
        Masuk
      </Button>
    </form>
  )
}
