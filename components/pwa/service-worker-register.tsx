'use client'

import { useEffect } from 'react'

// Never reloads automatically: a sheet/dialog might have unsaved form values.
// The status banner offers a manual "Muat ulang" button instead.
export function ServiceWorkerRegister() {
  useEffect(() => {
    if (process.env.NODE_ENV !== 'production') return
    if (!('serviceWorker' in navigator)) return

    const hadController = Boolean(navigator.serviceWorker.controller)
    const notify = () => window.dispatchEvent(new Event('motolog:update-available'))
    const onControllerChange = () => {
      if (hadController) notify()
    }
    navigator.serviceWorker.addEventListener('controllerchange', onControllerChange)

    const register = () => {
      navigator.serviceWorker
        .register('/sw.js')
        .then((registration) => {
          registration.addEventListener('updatefound', () => {
            const worker = registration.installing
            if (!worker || !hadController) return
            worker.addEventListener('statechange', () => {
              if (worker.state === 'installed') notify()
            })
          })
        })
        .catch(() => undefined)
    }

    if (document.readyState === 'complete') register()
    else {
      window.addEventListener('load', register, { once: true })
      return () => {
        window.removeEventListener('load', register)
        navigator.serviceWorker.removeEventListener('controllerchange', onControllerChange)
      }
    }
    return () => {
      navigator.serviceWorker.removeEventListener('controllerchange', onControllerChange)
    }
  }, [])

  return null
}
