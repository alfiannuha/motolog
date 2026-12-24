'use client'

import { CheckCircle2, CircleAlert } from 'lucide-react'
import {
  createContext,
  useCallback,
  useContext,
  useMemo,
  useState,
  type ReactNode,
} from 'react'

type ToastKind = 'success' | 'error'
type ToastAction = { label: string; onClick: () => void | Promise<void> }
type ToastItem = {
  id: number
  message: string
  kind: ToastKind
  action?: ToastAction
}
type ToastInput = {
  message: string
  kind?: ToastKind
  action?: ToastAction
  duration?: number
}

const ToastContext = createContext<(input: ToastInput | string) => void>(() => undefined)

export function useToast() {
  return useContext(ToastContext)
}

export function ToastProvider({ children }: { children: ReactNode }) {
  const [items, setItems] = useState<ToastItem[]>([])

  const show = useCallback((input: ToastInput | string) => {
    const message = typeof input === 'string' ? input : input.message
    const kind = typeof input === 'string' ? 'success' : (input.kind ?? 'success')
    const action = typeof input === 'string' ? undefined : input.action
    const duration =
      typeof input === 'string' ? 3000 : (input.duration ?? (action ? 8000 : 3000))
    const id = Date.now() + Math.random()
    setItems((current) => [...current, { id, message, kind, action }])
    setTimeout(() => {
      setItems((current) => current.filter((item) => item.id !== id))
    }, duration)
  }, [])

  const value = useMemo(() => show, [show])

  return (
    <ToastContext.Provider value={value}>
      {children}
      <div
        aria-live="polite"
        className="pointer-events-none fixed inset-x-0 bottom-24 z-[60] flex flex-col items-center gap-2 px-4"
      >
        {items.map((item) => {
          const Icon = item.kind === 'error' ? CircleAlert : CheckCircle2
          return (
            <div
              key={item.id}
              role="status"
              className={`motion-rise pointer-events-auto flex max-w-md flex-wrap items-center gap-2 rounded-2xl px-4 py-3 text-sm font-medium shadow-lg ${
                item.kind === 'error'
                  ? 'bg-overdue text-background'
                  : 'bg-card text-card-foreground ring-1 ring-border'
              }`}
            >
              <Icon className="size-4 shrink-0" aria-hidden="true" />
              <span className="min-w-0 flex-1">{item.message}</span>
              {item.action ? (
                <button
                  type="button"
                  onClick={() => {
                    const run = item.action?.onClick()
                    void Promise.resolve(run).finally(() => {
                      setItems((current) =>
                        current.filter((entry) => entry.id !== item.id),
                      )
                    })
                  }}
                  className={`min-h-10 shrink-0 rounded-lg px-3 py-1.5 text-sm font-semibold underline-offset-2 hover:underline ${
                    item.kind === 'error' ? 'text-background' : 'text-primary'
                  }`}
                >
                  {item.action.label}
                </button>
              ) : null}
            </div>
          )
        })}
      </div>
    </ToastContext.Provider>
  )
}
