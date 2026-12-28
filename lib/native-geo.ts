import type {
  BackgroundGeolocationPlugin,
  Location,
} from '@capacitor-community/background-geolocation'

import type { GpsFix } from '@/lib/trip'

export type NativeGeoError = { code: string; message: string }

export function isNativeApp(): boolean {
  if (typeof window === 'undefined') return false
  const capacitor = (
    window as unknown as {
      Capacitor?: { isNativePlatform?: () => boolean }
    }
  ).Capacitor
  return Boolean(capacitor?.isNativePlatform?.())
}

// Native shell (Tahap B) keeps GPS alive when the app is backgrounded.
// The plugin has no web implementation, so only call this in the native app.
export async function startNativeWatch(
  onFix: (fix: GpsFix) => void,
  onError: (error: NativeGeoError) => void,
): Promise<() => Promise<void>> {
  const { registerPlugin } = await import('@capacitor/core')
  const plugin = registerPlugin<BackgroundGeolocationPlugin>('BackgroundGeolocation')
  const id = await plugin.addWatcher(
    {
      backgroundTitle: 'MotoLog merekam perjalanan',
      backgroundMessage: 'Ketuk untuk kembali ke MotoLog',
      requestPermissions: true,
      stale: false,
      distanceFilter: 0,
    },
    (position: Location | undefined, error) => {
      if (error) {
        onError({ code: error.code ?? 'UNKNOWN', message: error.message })
        return
      }
      if (!position) return
      onFix({
        lat: position.latitude,
        lng: position.longitude,
        accuracy: Number.isFinite(position.accuracy)
          ? position.accuracy
          : null,
        speed:
          position.speed != null && Number.isFinite(position.speed)
            ? position.speed
            : null,
        timestamp: position.time ?? Date.now(),
      })
    },
  )
  return () => plugin.removeWatcher({ id })
}
