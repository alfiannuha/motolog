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
type ToastItem = { id: number; message: string; kind: ToastKind }
type ToastInput = { message: string; kind?: ToastKind }

const ToastContext = createContext<(input: ToastInput | string) => void>(() => undefined)

export function useToast() {
  return useContext(ToastContext)
}

export function ToastProvider({ children }: { children: ReactNode }) {
  const [items, setItems] = useState<ToastItem[]>([])

  const show = useCallback((input: ToastInput | string) => {
    const message = typeof input === 'string' ? input : input.message
    const kind = typeof input === 'string' ? 'success' : (input.kind ?? 'success')
    const id = Date.now() + Math.random()
    setItems((current) => [...current, { id, message, kind }])
    setTimeout(() => {
      setItems((current) => current.filter((item) => item.id !== id))
    }, 3000)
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
              className={`pointer-events-auto flex max-w-md items-center gap-2 rounded-2xl px-4 py-3 text-sm font-medium shadow-lg ${
                item.kind === 'error'
                  ? 'bg-overdue text-white'
                  : 'bg-card text-card-foreground ring-1 ring-border'
              }`}
            >
              <Icon className="size-4 shrink-0" aria-hidden="true" />
              {item.message}
            </div>
          )
        })}
      </div>
    </ToastContext.Provider>
  )
}
