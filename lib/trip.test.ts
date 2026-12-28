import assert from 'node:assert/strict'
import { test } from 'node:test'

import {
  GPS_GAP_SECONDS,
  calculateTripStats,
  filterGpsTrack,
  formatTripDistance,
  formatTripDuration,
  haversineMeters,
  privacyTrimRoute,
  shouldKeepFix,
} from './trip.ts'
import type { TripPoint } from './trip.ts'

const M_PER_DEG_LAT = 111_195

function fixAt(
  metersFromStart: number,
  timestamp: number,
  extra: Partial<TripPoint> = {},
): TripPoint {
  return {
    lat: metersFromStart / M_PER_DEG_LAT,
    lng: 0,
    accuracy: 5,
    speed: null,
    timestamp,
    ...extra,
  }
}

test('haversine menghitung jarak 1 derajat lintang sekitar 111 km', () => {
  const distance = haversineMeters({ lat: 0, lng: 0 }, { lat: 1, lng: 0 })
  assert.ok(Math.abs(distance - 111_195) < 100, `jarak=${distance}`)
})

test('haversine 0,001 derajat sekitar 111 meter dan simetris', () => {
  const a = { lat: -6.2, lng: 106.8 }
  const b = { lat: -6.201, lng: 106.8 }
  const forward = haversineMeters(a, b)
  const backward = haversineMeters(b, a)
  assert.ok(Math.abs(forward - 111.2) < 2, `jarak=${forward}`)
  assert.ok(Math.abs(forward - backward) < 1e-6)
  assert.equal(haversineMeters(a, a), 0)
})

test('saringan GPS membuang akurasi lebih dari 30 m', () => {
  const result = filterGpsTrack([
    { lat: 0, lng: 0, accuracy: 30, timestamp: 0 },
    { lat: 0.0001, lng: 0, accuracy: 31, timestamp: 1000 },
    { lat: 0.0002, lng: 0, accuracy: 12, timestamp: 2000 },
  ])
  assert.equal(result.points.length, 2)
  assert.equal(result.points[1].lat, 0.0002)
})

test('saringan GPS membuang lompatan tidak wajar', () => {
  const result = filterGpsTrack([
    { lat: 0, lng: 0, accuracy: 5, timestamp: 0 },
    { lat: 1, lng: 0, accuracy: 5, timestamp: 1000 }, // ~111 km dalam 1 s
    { lat: 0.0002, lng: 0, accuracy: 5, timestamp: 2000 },
  ])
  assert.equal(result.points.length, 2)
  assert.equal(result.points[1].lat, 0.0002)
})

test('saringan GPS menolak waktu mundur atau sama', () => {
  const first = fixAt(0, 10_000)
  assert.equal(shouldKeepFix(first, fixAt(10, 10_000)), null)
  assert.equal(shouldKeepFix(first, fixAt(10, 9_000)), null)
  assert.ok(shouldKeepFix(first, fixAt(10, 11_000)))
})

test('saringan GPS menandai celah saat rekaman terputus', () => {
  const gapMs = (GPS_GAP_SECONDS + 30) * 1000
  const result = filterGpsTrack([
    { lat: 0, lng: 0, accuracy: 5, timestamp: 0 },
    { lat: 0.0001, lng: 0, accuracy: 5, timestamp: 10_000 },
    { lat: 0.0002, lng: 0, accuracy: 5, timestamp: 10_000 + gapMs },
  ])
  assert.equal(result.points.length, 3)
  assert.equal(result.gaps.length, 1)
  assert.equal(result.gaps[0].afterIndex, 1)
})

test('statistik: jarak, durasi, rata-rata, dan kecepatan tertinggi', () => {
  const track = filterGpsTrack([
    { lat: 0, lng: 0, accuracy: 5, timestamp: 0 },
    { lat: 0.001, lng: 0, accuracy: 5, timestamp: 10_000 },
    { lat: 0.003, lng: 0, accuracy: 5, timestamp: 20_000 },
  ])
  const stats = calculateTripStats(track, 0, 20_000)
  assert.ok(Math.abs(stats.distanceM - 333.6) < 2, `jarak=${stats.distanceM}`)
  assert.equal(stats.durationS, 20)
  assert.ok(Math.abs(stats.avgSpeedKmh - 60.05) < 0.5)
  assert.ok(Math.abs(stats.maxSpeedKmh - 80) < 0.5)
})

test('statistik tidak menjumlahkan segmen yang terputus celah', () => {
  const gapMs = (GPS_GAP_SECONDS + 60) * 1000
  const track = filterGpsTrack([
    { lat: 0, lng: 0, accuracy: 5, timestamp: 0 },
    { lat: 0.001, lng: 0, accuracy: 5, timestamp: 10_000 }, // ~111 m
    { lat: 0.002, lng: 0, accuracy: 5, timestamp: 10_000 + gapMs }, // lewat celah
  ])
  const stats = calculateTripStats(track, 0, 10_000 + gapMs)
  assert.ok(Math.abs(stats.distanceM - 111.2) < 2, `jarak=${stats.distanceM}`)
  assert.equal(stats.durationS, GPS_GAP_SECONDS + 70)
})

test('privasi: 200 m awal dan akhir rute disembunyikan', () => {
  const points = Array.from({ length: 11 }, (_, i) =>
    fixAt(i * 100, i * 10_000),
  )
  const trimmed = privacyTrimRoute(points)
  assert.ok(trimmed.length > 0)
  assert.ok(trimmed[0].lat >= 200 / M_PER_DEG_LAT)
  assert.ok(trimmed.at(-1)!.lat <= 800 / M_PER_DEG_LAT)
  assert.ok(haversineMeters(points[0], trimmed[0]) >= 200)
  assert.ok(haversineMeters(trimmed.at(-1)!, points.at(-1)!) >= 200)
})

test('privasi: rute pendek kurang dari 400 m tidak disimpan', () => {
  const points = [fixAt(0, 0), fixAt(100, 10_000), fixAt(300, 30_000)]
  assert.deepEqual(privacyTrimRoute(points), [])
  assert.deepEqual(privacyTrimRoute([fixAt(0, 0)]), [])
})

test('format jarak, durasi, dan angka Indonesia', () => {
  assert.equal(formatTripDistance(850), '850 m')
  assert.equal(formatTripDistance(12_345), '12,3 km')
  assert.equal(formatTripDuration(45), '45 d')
  assert.equal(formatTripDuration(125), '2 m 5 d')
  assert.equal(formatTripDuration(3720), '1 j 2 m')
})
