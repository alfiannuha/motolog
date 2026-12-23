'use client'

import { Loader2 } from 'lucide-react'
import { useActionState } from 'react'

import { login, type LoginState } from '@/actions/auth'

const initial: LoginState = { error: null }

const fieldClass =
  'w-full rounded-lg border border-black/15 bg-transparent px-3 py-2 text-base outline-none focus:border-black dark:border-white/15 dark:focus:border-white'

export function LoginForm() {
  const [state, action, pending] = useActionState(login, initial)

  return (
    <form action={action} className="mt-6 grid gap-4">
      <label className="grid gap-1 text-sm">
        Email
        <input
          name="email"
          type="email"
          required
          autoComplete="email"
          className={fieldClass}
        />
      </label>
      <label className="grid gap-1 text-sm">
        Kata sandi
        <input
          name="password"
          type="password"
          required
          autoComplete="current-password"
          className={fieldClass}
        />
      </label>

      {state.error ? (
        <p role="alert" className="text-sm text-red-600">
          {state.error}
        </p>
      ) : null}

      <button
        type="submit"
        disabled={pending}
        className="flex items-center justify-center gap-2 rounded-lg bg-black px-4 py-2 text-sm font-medium text-white disabled:opacity-50 dark:bg-white dark:text-black"
      >
        {pending ? <Loader2 className="size-4 animate-spin" /> : null}
        Masuk
      </button>
    </form>
  )
}
