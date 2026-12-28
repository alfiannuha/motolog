'use client'

import {
  Loader2,
  MapPin,
  Navigation,
  Play,
  Square,
  Trash2,
} from 'lucide-react'
import { useRouter } from 'next/navigation'
import { useCallback, useEffect, useRef, useState } from 'react'

import { saveTrip } from '@/actions/trips'
import { RouteMap } from '@/components/trips/route-map'
import { Button } from '@/components/ui/button'
import { useToast } from '@/components/ui/toast'
import { isNativeApp, startNativeWatch } from '@/lib/native-geo'
import {
  GPS_MAX_ACCURACY_M,
  calculateTripStats,
  detectGaps,
  formatTripDistance,
  formatTripDuration,
  formatTripSpeed,
  shouldKeepFix,
} from '@/lib/trip'
import type { GpsFix, TripPoint } from '@/lib/trip'
import { formatKm } from '@/lib/utils'

const DRAFT_KEY = 'motolog-trip-draft-v1'

type RecorderVehicle = {
  id: string
  name: string
  current_odometer: number
  estimated_odometer: number | null
}

type Phase = 'idle' | 'recording' | 'paused' | 'saving' | 'save-error'

type LiveStats = {
  count: number
  distanceM: number
  durationS: number
  avgSpeedKmh: number
  maxSpeedKmh: number
  gaps: number
  points: TripPoint[]
}

type WakeLockSentinelLike = {
  release: () => Promise<void>
  addEventListener?: (type: string, listener: () => void) => void
}

type NavigatorWithWakeLock = Navigator & {
  wakeLock?: {
    request: (type: 'screen') => Promise<WakeLockSentinelLike>
  }
}

const EMPTY_LIVE: LiveStats = {
  count: 0,
  distanceM: 0,
  durationS: 0,
  avgSpeedKmh: 0,
  maxSpeedKmh: 0,
  gaps: 0,
  points: [],
}

function emptyLive(): LiveStats {
  return { ...EMPTY_LIVE, points: [] }
}

function isTripPoint(value: unknown): value is TripPoint {
  if (!value || typeof value !== 'object') return false
  const point = value as Record<string, unknown>
  return (
    typeof point.lat === 'number' &&
    Number.isFinite(point.lat) &&
    typeof point.lng === 'number' &&
    Number.isFinite(point.lng) &&
    typeof point.timestamp === 'number' &&
    Number.isFinite(point.timestamp)
  )
}

function readDraft(): {
  vehicleId: string
  startedAt: number
  points: TripPoint[]
} | null {
  try {
    const raw = window.localStorage.getItem(DRAFT_KEY)
    if (!raw) return null
    const parsed = JSON.parse(raw) as Record<string, unknown>
    if (
      !parsed ||
      typeof parsed.startedAt !== 'number' ||
      !Number.isFinite(parsed.startedAt) ||
      !Array.isArray(parsed.points)
    ) {
      return null
    }
    const points = parsed.points
      .filter(isTripPoint)
      .map((point) => ({
        lat: point.lat,
        lng: point.lng,
        accuracy:
          typeof point.accuracy === 'number' && Number.isFinite(point.accuracy)
            ? point.accuracy
            : null,
        speed:
          typeof point.speed === 'number' && Number.isFinite(point.speed)
            ? point.speed
            : null,
        timestamp: point.timestamp,
      }))
    return {
      vehicleId: typeof parsed.vehicleId === 'string' ? parsed.vehicleId : '',
      startedAt: parsed.startedAt,
      points,
    }
  } catch {
    return null
  }
}

export function TripRecorder({ vehicles }: { vehicles: RecorderVehicle[] }) {
  const router = useRouter()
  const toast = useToast()
  const [vehicleId, setVehicleId] = useState(vehicles[0]?.id ?? '')
  const vehicleIdRef = useRef(vehicles[0]?.id ?? '')
  const [phase, setPhase] = useState<Phase>('idle')
  const phaseRef = useRef<Phase>('idle')
  const [, setStartedAt] = useState<number | null>(null)
  const startedAtRef = useRef<number | null>(null)
  const endedAtRef = useRef<number | null>(null)
  const pointsRef = useRef<TripPoint[]>([])
  const [live, setLive] = useState<LiveStats>(emptyLive)
  const [lastAccuracy, setLastAccuracy] = useState<number | null>(null)
  const lastAccuracyRef = useRef<number | null>(null)
  const [geoError, setGeoError] = useState<string | null>(null)
  const [saveError, setSaveError] = useState<string | null>(null)
  const [wakeLock, setWakeLock] = useState<
    'inactive' | 'active' | 'unsupported'
  >('inactive')
  const watchIdRef = useRef<number | null>(null)
  const nativeActiveRef = useRef(false)
  const nativeCleanupRef = useRef<(() => Promise<void>) | null>(null)
  const watchTokenRef = useRef(0)
  const [nativeMode, setNativeMode] = useState(false)
  const wakeLockRef = useRef<WakeLockSentinelLike | null>(null)
  const lastUiRef = useRef(0)
  const lastPersistRef = useRef(0)
  const savingRef = useRef(false)

  const setPhaseBoth = useCallback((next: Phase) => {
    phaseRef.current = next
    setPhase(next)
  }, [])

  const updateLive = useCallback((force = false) => {
    const now = Date.now()
    if (!force && now - lastUiRef.current < 500) return
    lastUiRef.current = now
    const points = pointsRef.current
    const gaps = detectGaps(points)
    const stats = calculateTripStats(
      { points, gaps },
      startedAtRef.current ?? now,
      now,
    )
    setLive({
      count: points.length,
      distanceM: stats.distanceM,
      durationS: stats.durationS,
      avgSpeedKmh: stats.avgSpeedKmh,
      maxSpeedKmh: stats.maxSpeedKmh,
      gaps: gaps.length,
      points: [...points],
    })
  }, [])

  const persistDraft = useCallback(() => {
    if (startedAtRef.current == null) return
    try {
      window.localStorage.setItem(
        DRAFT_KEY,
        JSON.stringify({
          vehicleId: vehicleIdRef.current,
          startedAt: startedAtRef.current,
          points: pointsRef.current,
        }),
      )
      lastPersistRef.current = Date.now()
    } catch {
      // storage full/unavailable: keep recording in memory
    }
  }, [])

  const clearDraft = useCallback(() => {
    try {
      window.localStorage.removeItem(DRAFT_KEY)
    } catch {
      // ignore
    }
  }, [])

  const handleFix = useCallback(
    (fix: GpsFix) => {
      setGeoError(null)
      const accuracy =
        fix.accuracy != null && Number.isFinite(fix.accuracy) ? fix.accuracy : null
      lastAccuracyRef.current = accuracy
      setLastAccuracy(accuracy)
      const next = shouldKeepFix(pointsRef.current.at(-1) ?? null, fix)
      if (!next) return
      pointsRef.current = [...pointsRef.current, next]
      updateLive()
      if (
        pointsRef.current.length % 5 === 0 ||
        Date.now() - lastPersistRef.current >= 5000
      ) {
        persistDraft()
      }
    },
    [persistDraft, updateLive],
  )

  const stopWatch = useCallback(() => {
    watchTokenRef.current += 1
    if (watchIdRef.current != null) {
      if ('geolocation' in navigator) {
        navigator.geolocation.clearWatch(watchIdRef.current)
      }
      watchIdRef.current = null
    }
    nativeActiveRef.current = false
    const cleanup = nativeCleanupRef.current
    nativeCleanupRef.current = null
    if (cleanup) void cleanup().catch(() => undefined)
  }, [])

  const acquireWakeLock = useCallback(async () => {
    const nav = navigator as NavigatorWithWakeLock
    if (!nav.wakeLock) {
      setWakeLock('unsupported')
      return
    }
    try {
      const sentinel = await nav.wakeLock.request('screen')
      wakeLockRef.current = sentinel
      setWakeLock('active')
      sentinel.addEventListener?.('release', () => {
        if (wakeLockRef.current === sentinel) {
          wakeLockRef.current = null
          setWakeLock('inactive')
        }
      })
    } catch {
      setWakeLock('inactive')
    }
  }, [])

  const releaseWakeLock = useCallback(async () => {
    const lock = wakeLockRef.current
    wakeLockRef.current = null
    if (!lock) return
    try {
      await lock.release()
    } catch {
      // already released by the browser
    }
    setWakeLock('inactive')
  }, [])

  const startWatch = useCallback(() => {
    if (nativeMode) {
      if (nativeActiveRef.current) return
      nativeActiveRef.current = true
      setGeoError(null)
      const token = watchTokenRef.current
      void startNativeWatch(handleFix, (error) => {
        if (token !== watchTokenRef.current || !nativeActiveRef.current) return
        if (error.code === 'NOT_AUTHORIZED') {
          setGeoError(
            'Izin lokasi ditolak. Aktifkan izin lokasi untuk merekam perjalanan.',
          )
        } else {
          setGeoError('GPS belum menangkap lokasi. Coba di area terbuka.')
        }
      })
        .then((cleanup) => {
          if (token !== watchTokenRef.current || !nativeActiveRef.current) {
            void cleanup().catch(() => undefined)
            return
          }
          nativeCleanupRef.current = cleanup
        })
        .catch(() => {
          if (token !== watchTokenRef.current) return
          nativeActiveRef.current = false
          setGeoError('Gagal merekam di latar belakang. Coba mulai ulang.')
        })
      return
    }
    if (!('geolocation' in navigator)) {
      setGeoError('Perangkat ini tidak mendukung GPS.')
      return
    }
    if (watchIdRef.current != null) return
    setGeoError(null)
    watchIdRef.current = navigator.geolocation.watchPosition(
      (position) => {
        handleFix({
          lat: position.coords.latitude,
          lng: position.coords.longitude,
          accuracy: Number.isFinite(position.coords.accuracy)
            ? position.coords.accuracy
            : null,
          speed: position.coords.speed,
          timestamp: position.timestamp,
        })
      },
      (error) => {
        if (error.code === error.PERMISSION_DENIED) {
          setGeoError(
            'Izin lokasi ditolak. Aktifkan izin lokasi untuk merekam perjalanan.',
          )
        } else {
          setGeoError('GPS belum menangkap lokasi. Coba di area terbuka.')
        }
      },
      { enableHighAccuracy: true, maximumAge: 0, timeout: 15_000 },
    )
  }, [handleFix, nativeMode])

  const startRecording = useCallback(
    (resume = false) => {
      if (!vehicleIdRef.current) return
      if (!resume) {
        startedAtRef.current = Date.now()
        endedAtRef.current = null
        setStartedAt(startedAtRef.current)
        pointsRef.current = []
        lastAccuracyRef.current = null
        setLastAccuracy(null)
        setSaveError(null)
        setLive(emptyLive())
        updateLive(true)
      } else {
        setSaveError(null)
      }
      setPhaseBoth('recording')
      persistDraft()
      if (!nativeMode) void acquireWakeLock()
      startWatch()
    },
    [acquireWakeLock, nativeMode, persistDraft, setPhaseBoth, startWatch, updateLive],
  )

  const submitTrip = useCallback(async () => {
    const started = startedAtRef.current
    if (started == null || savingRef.current) return
    savingRef.current = true
    setSaveError(null)
    setPhaseBoth('saving')
    try {
      const result = await saveTrip({
        vehicleId: vehicleIdRef.current,
        startedAt: new Date(started).toISOString(),
        endedAt: new Date(endedAtRef.current ?? Date.now()).toISOString(),
        points: pointsRef.current,
      })
      if (!result.ok) {
        setSaveError(result.error)
        setPhaseBoth('save-error')
        return
      }
      clearDraft()
      pointsRef.current = []
      startedAtRef.current = null
      endedAtRef.current = null
      setStartedAt(null)
      lastAccuracyRef.current = null
      setLastAccuracy(null)
      setLive(emptyLive())
      setPhaseBoth('idle')
      toast('Perjalanan tersimpan')
      router.refresh()
    } catch {
      setSaveError(
        'Gagal menyimpan perjalanan. Periksa koneksi lalu coba lagi.',
      )
      setPhaseBoth('save-error')
    } finally {
      savingRef.current = false
    }
  }, [clearDraft, router, setPhaseBoth, toast])

  const finishRecording = useCallback(async () => {
    endedAtRef.current = Date.now()
    stopWatch()
    await releaseWakeLock()
    await submitTrip()
  }, [releaseWakeLock, stopWatch, submitTrip])

  const discardRecording = useCallback(() => {
    if (!window.confirm('Buang rekaman perjalanan ini?')) return
    stopWatch()
    void releaseWakeLock()
    clearDraft()
    pointsRef.current = []
    startedAtRef.current = null
    endedAtRef.current = null
    setStartedAt(null)
    lastAccuracyRef.current = null
    setLastAccuracy(null)
    setLive(emptyLive())
    setGeoError(null)
    setSaveError(null)
    setPhaseBoth('idle')
  }, [clearDraft, releaseWakeLock, setPhaseBoth, stopWatch])

  useEffect(() => {
    const draft = readDraft()
    if (!draft) return
    const savedVehicle = vehicles.some((vehicle) => vehicle.id === draft.vehicleId)
      ? draft.vehicleId
      : null
    if (!savedVehicle) {
      clearDraft()
      return
    }
    let cancelled = false
    vehicleIdRef.current = savedVehicle
    startedAtRef.current = draft.startedAt
    pointsRef.current = draft.points
    lastAccuracyRef.current = draft.points.at(-1)?.accuracy ?? null
    Promise.resolve().then(() => {
      if (cancelled) return
      setVehicleId(savedVehicle)
      setStartedAt(draft.startedAt)
      setLastAccuracy(lastAccuracyRef.current)
      setPhaseBoth('paused')
      updateLive(true)
    })
    return () => {
      cancelled = true
    }
    // Only restore the draft on mount; later vehicle prop changes should not
    // overwrite an active recording.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  useEffect(() => {
    if (isNativeApp()) Promise.resolve().then(() => setNativeMode(true))
  }, [])

  useEffect(() => {
    const onVisibility = () => {
      if (
        !nativeMode &&
        document.visibilityState === 'visible' &&
        phaseRef.current === 'recording'
      ) {
        void acquireWakeLock()
      }
    }
    document.addEventListener('visibilitychange', onVisibility)
    return () => document.removeEventListener('visibilitychange', onVisibility)
  }, [acquireWakeLock, nativeMode])

  useEffect(() => {
    if (phase !== 'recording' && phase !== 'paused') return
    const timer = window.setInterval(() => updateLive(true), 1000)
    return () => window.clearInterval(timer)
  }, [phase, updateLive])

  useEffect(() => {
    return () => {
      if (startedAtRef.current != null) {
        try {
          window.localStorage.setItem(
            DRAFT_KEY,
            JSON.stringify({
              vehicleId: vehicleIdRef.current,
              startedAt: startedAtRef.current,
              points: pointsRef.current,
            }),
          )
        } catch {
          // ignore
        }
      }
      if (watchIdRef.current != null && 'geolocation' in navigator) {
        navigator.geolocation.clearWatch(watchIdRef.current)
      }
      nativeActiveRef.current = false
      watchTokenRef.current += 1
      const nativeCleanup = nativeCleanupRef.current
      nativeCleanupRef.current = null
      if (nativeCleanup) void nativeCleanup().catch(() => undefined)
      const lock = wakeLockRef.current
      wakeLockRef.current = null
      if (lock) void lock.release().catch(() => undefined)
    }
  }, [])

  const selectedVehicle =
    vehicles.find((vehicle) => vehicle.id === vehicleId) ?? vehicles[0]
  const estimatedOdometer = selectedVehicle
    ? (selectedVehicle.estimated_odometer ?? selectedVehicle.current_odometer)
    : null
  const accuracyLabel =
    lastAccuracy == null
      ? 'Mencari sinyal GPS…'
      : lastAccuracy > GPS_MAX_ACCURACY_M
        ? `Sinyal lemah (±${Math.round(lastAccuracy)} m) — titik dibuang`
        : `GPS aktif (±${Math.round(lastAccuracy)} m)`

  return (
    <section className="mb-8 rounded-2xl border border-border bg-card p-4 text-card-foreground">
      <div className="mb-3 flex items-center gap-2">
        <Navigation className="size-5 shrink-0 text-primary" aria-hidden="true" />
        <h2 className="text-base font-semibold">Rekam perjalanan</h2>
      </div>

      {phase === 'idle' ? (
        <>
          <label className="block">
            <span className="mb-1 block text-sm font-medium text-muted-foreground">
              Kendaraan
            </span>
            <select
              className="field"
              value={vehicleId}
              onChange={(event) => {
                vehicleIdRef.current = event.target.value
                setVehicleId(event.target.value)
              }}
            >
              {vehicles.map((vehicle) => (
                <option key={vehicle.id} value={vehicle.id}>
                  {vehicle.name}
                </option>
              ))}
            </select>
          </label>

          {selectedVehicle && estimatedOdometer != null ? (
            <div className="mt-3">
              <p className="flex flex-wrap items-baseline justify-between gap-2 text-sm text-muted-foreground">
                <span>Perkiraan odometer</span>
                <span className="text-base font-semibold text-foreground tabular-nums">
                  {formatKm(Math.round(estimatedOdometer * 10) / 10)}
                </span>
              </p>
              <p className="mt-1 text-xs text-muted-foreground">
                Jarak trip menambah perkiraan ini. Saat kamu mengisi angka
                speedometer lewat Update KM, angka itu yang dipakai.
              </p>
            </div>
          ) : null}

          <Button
            type="button"
            className="mt-4 w-full rounded-full"
            onClick={() => startRecording(false)}
            disabled={!vehicleId}
          >
            <Play className="size-4" aria-hidden="true" />
            Mulai
          </Button>
        </>
      ) : (
        <div className="rounded-2xl border border-border bg-muted/30 p-4">
          {selectedVehicle ? (
            <p className="mb-2 text-sm font-medium text-muted-foreground break-words">
              {selectedVehicle.name}
            </p>
          ) : null}
          <div className="flex items-baseline justify-between gap-3">
            <div>
              <p className="text-sm text-muted-foreground">Jarak</p>
              <p className="text-3xl font-bold tabular-nums">
                {formatTripDistance(live.distanceM)}
              </p>
            </div>
            <div className="text-right">
              <p className="text-sm text-muted-foreground">Durasi</p>
              <p className="text-2xl font-bold tabular-nums">
                {formatTripDuration(live.durationS)}
              </p>
            </div>
          </div>

          <dl className="mt-3 grid grid-cols-3 gap-2 text-sm">
            <div>
              <dt className="text-muted-foreground">Rata-rata</dt>
              <dd className="font-semibold tabular-nums">
                {formatTripSpeed(live.avgSpeedKmh)}
              </dd>
            </div>
            <div>
              <dt className="text-muted-foreground">Tertinggi</dt>
              <dd className="font-semibold tabular-nums">
                {formatTripSpeed(live.maxSpeedKmh)}
              </dd>
            </div>
            <div>
              <dt className="text-muted-foreground">Titik GPS</dt>
              <dd className="font-semibold tabular-nums">{live.count}</dd>
            </div>
          </dl>

          <RouteMap
            points={live.points}
            className="mt-3 h-36 w-full rounded-xl border border-border"
            emptyLabel="Menunggu titik GPS…"
          />

          <div className="mt-3 flex flex-wrap items-center gap-x-3 gap-y-1 text-xs text-muted-foreground">
            <span className="inline-flex items-center gap-1">
              <MapPin className="size-3.5" aria-hidden="true" />
              {accuracyLabel}
            </span>
            {live.gaps > 0 ? (
              <span>{live.gaps} celah sinyal ditandai</span>
            ) : null}
            {nativeMode ? (
              <span>Rekam latar belakang aktif</span>
            ) : wakeLock === 'active' ? (
              <span>Layar menyala</span>
            ) : wakeLock === 'unsupported' ? (
              <span>Jaga layar tetap menyala</span>
            ) : null}
          </div>

          {phase === 'paused' ? (
            <p className="mt-3 rounded-xl border border-due/40 bg-due/10 px-3 py-2 text-sm text-due">
              Rekaman sebelumnya belum selesai. Lanjutkan merekam atau
              selesaikan sekarang.
            </p>
          ) : null}

          {geoError ? (
            <p
              role="alert"
              className="mt-3 rounded-xl border border-overdue/40 bg-overdue/10 px-3 py-2 text-sm text-overdue"
            >
              {geoError}
            </p>
          ) : null}

          {phase === 'save-error' && saveError ? (
            <p
              role="alert"
              className="mt-3 rounded-xl border border-overdue/40 bg-overdue/10 px-3 py-2 text-sm text-overdue"
            >
              {saveError}
            </p>
          ) : null}

          <p className="mt-3 text-xs text-muted-foreground">
            {nativeMode
              ? 'Rekaman tetap berjalan di latar belakang lewat aplikasi MotoLog. Saat disimpan, 200 m awal dan akhir rute disembunyikan.'
              : 'Rekaman hanya berjalan selama halaman ini terbuka. Saat disimpan, 200 m awal dan akhir rute disembunyikan.'}
          </p>

          <div className="mt-4 flex flex-col gap-2">
            {phase === 'recording' ? (
              <Button
                type="button"
                className="w-full rounded-full"
                onClick={() => void finishRecording()}
              >
                <Square className="size-4" aria-hidden="true" />
                Selesai
              </Button>
            ) : null}

            {phase === 'paused' ? (
              <>
                <Button
                  type="button"
                  className="w-full rounded-full"
                  onClick={() => startRecording(true)}
                >
                  <Play className="size-4" aria-hidden="true" />
                  Lanjutkan
                </Button>
                <Button
                  type="button"
                  variant="outline"
                  className="w-full rounded-full"
                  onClick={() => void finishRecording()}
                >
                  <Square className="size-4" aria-hidden="true" />
                  Selesaikan
                </Button>
              </>
            ) : null}

            {phase === 'saving' ? (
              <Button type="button" className="w-full rounded-full" disabled>
                <Loader2 className="size-4 animate-spin" aria-hidden="true" />
                Menyimpan perjalanan…
              </Button>
            ) : null}

            {phase === 'save-error' ? (
              <Button
                type="button"
                className="w-full rounded-full"
                onClick={() => void submitTrip()}
              >
                Coba lagi
              </Button>
            ) : null}

            {phase === 'recording' ||
            phase === 'paused' ||
            phase === 'save-error' ? (
              <Button
                type="button"
                variant="ghost"
                className="w-full rounded-full text-overdue"
                onClick={discardRecording}
              >
                <Trash2 className="size-4" aria-hidden="true" />
                Buang rekaman
              </Button>
            ) : null}
          </div>
        </div>
      )}
    </section>
  )
}
