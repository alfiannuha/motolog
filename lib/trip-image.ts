'use client'

import {
  formatTripDate,
  formatTripDistance,
  formatTripDuration,
  formatTripSpeed,
  splitRouteSegments,
} from '@/lib/trip'
import type { TripPoint } from '@/lib/trip'

export type TripImageVariant = 'photo' | 'card' | 'sticker'

export type TripImageData = {
  tripId: string
  vehicleName: string
  startedAt: string
  distanceM: number
  durationS: number
  avgSpeedKmh: number
  maxSpeedKmh: number
  points: TripPoint[]
}

export type TripImageSource = {
  id: string
  started_at: string
  distance_m: number
  duration_s: number
  avg_speed_kmh: number
  max_speed_kmh: number
  route_points: TripPoint[]
  vehicle: { name: string } | null
}

export function toTripImageData(trip: TripImageSource): TripImageData {
  return {
    tripId: trip.id,
    vehicleName: trip.vehicle?.name ?? 'Kendaraan',
    startedAt: trip.started_at,
    distanceM: trip.distance_m,
    durationS: trip.duration_s,
    avgSpeedKmh: trip.avg_speed_kmh,
    maxSpeedKmh: trip.max_speed_kmh,
    points: trip.route_points,
  }
}

const WIDTH = 1080
const HEIGHT = 1920
const BG = '#08090B'
const CARD = '#1C1C1E'
const TEXT = '#FFFFFF'
const SECONDARY = '#98989F'
const ACCENT = '#0A84FF'
const SAFE = '#30D158'
const DARK_TEXT = '#111114'

function roundedRect(
  ctx: CanvasRenderingContext2D,
  x: number,
  y: number,
  width: number,
  height: number,
  radius: number,
) {
  const r = Math.min(radius, width / 2, height / 2)
  ctx.beginPath()
  ctx.moveTo(x + r, y)
  ctx.arcTo(x + width, y, x + width, y + height, r)
  ctx.arcTo(x + width, y + height, x, y + height, r)
  ctx.arcTo(x, y + height, x, y, r)
  ctx.arcTo(x, y, x + width, y, r)
  ctx.closePath()
}

function drawWrappedText(
  ctx: CanvasRenderingContext2D,
  text: string,
  x: number,
  y: number,
  maxWidth: number,
  lineHeight: number,
  maxLines = 2,
): number {
  const words = text.trim().split(/\s+/)
  const lines: string[] = []
  let current = ''

  for (const word of words) {
    const next = current ? `${current} ${word}` : word
    if (ctx.measureText(next).width <= maxWidth || !current) {
      current = next
    } else {
      lines.push(current)
      current = word
    }
  }
  if (current) lines.push(current)

  const shown = lines.slice(0, maxLines)
  if (lines.length > maxLines) {
    let last = shown[maxLines - 1]
    while (last.length > 1 && ctx.measureText(`${last}…`).width > maxWidth) {
      last = last.slice(0, -1)
    }
    shown[maxLines - 1] = `${last}…`
  }

  shown.forEach((line, index) => {
    ctx.fillText(line, x, y + index * lineHeight)
  })
  return y + shown.length * lineHeight
}

function projectRoute(
  points: TripPoint[],
  x: number,
  y: number,
  width: number,
  height: number,
) {
  if (points.length === 0) return []
  const meanLat =
    points.reduce((sum, point) => sum + point.lat, 0) / points.length
  const cosLat = Math.cos((meanLat * Math.PI) / 180)
  const raw = points.map((point) => ({ x: point.lng * cosLat, y: -point.lat }))
  const minX = Math.min(...raw.map((point) => point.x))
  const maxX = Math.max(...raw.map((point) => point.x))
  const minY = Math.min(...raw.map((point) => point.y))
  const maxY = Math.max(...raw.map((point) => point.y))
  const rawWidth = maxX - minX
  const rawHeight = maxY - minY
  const scale = Math.min(
    rawWidth > 0 ? width / rawWidth : Infinity,
    rawHeight > 0 ? height / rawHeight : Infinity,
  )
  const safeScale = Number.isFinite(scale) && scale > 0 ? scale : 1
  const offsetX = x + (width - rawWidth * safeScale) / 2 - minX * safeScale
  const offsetY = y + (height - rawHeight * safeScale) / 2 - minY * safeScale
  return raw.map((point) => ({
    x: point.x * safeScale + offsetX,
    y: point.y * safeScale + offsetY,
  }))
}

function drawRoute(
  ctx: CanvasRenderingContext2D,
  points: TripPoint[],
  box: { x: number; y: number; width: number; height: number },
  color: string,
  placeholderColor: string,
) {
  const projected = projectRoute(
    points,
    box.x,
    box.y,
    box.width,
    box.height,
  )
  if (projected.length < 2) {
    ctx.fillStyle = placeholderColor
    ctx.font = '500 30px -apple-system, BlinkMacSystemFont, sans-serif'
    ctx.textAlign = 'center'
    ctx.fillText(
      'Rute disembunyikan demi privasi',
      box.x + box.width / 2,
      box.y + box.height / 2,
    )
    ctx.textAlign = 'left'
    return
  }

  const segments = splitRouteSegments(points)
  ctx.save()
  ctx.strokeStyle = color
  ctx.lineWidth = 12
  ctx.lineCap = 'round'
  ctx.lineJoin = 'round'
  ctx.shadowColor = color
  ctx.shadowBlur = 18
  let cursor = 0
  for (const segment of segments) {
    const coords = projected.slice(cursor, cursor + segment.length)
    cursor += segment.length
    if (coords.length < 2) continue
    ctx.beginPath()
    coords.forEach((point, index) => {
      if (index === 0) ctx.moveTo(point.x, point.y)
      else ctx.lineTo(point.x, point.y)
    })
    ctx.stroke()
  }
  ctx.restore()

  const start = projected[0]
  const end = projected[projected.length - 1]
  if (start && end) {
    for (const [dot, fill] of [
      [start, SAFE],
      [end, color],
    ] as const) {
      ctx.beginPath()
      ctx.arc(dot.x, dot.y, 18, 0, Math.PI * 2)
      ctx.fillStyle = fill
      ctx.fill()
      ctx.lineWidth = 6
      ctx.strokeStyle = '#FFFFFF'
      ctx.stroke()
    }
  }
}

function drawStatColumn(
  ctx: CanvasRenderingContext2D,
  label: string,
  value: string,
  x: number,
  y: number,
  valueColor: string,
  labelColor: string,
) {
  ctx.fillStyle = labelColor
  ctx.font = '500 26px -apple-system, BlinkMacSystemFont, sans-serif'
  ctx.fillText(label, x, y)
  ctx.fillStyle = valueColor
  ctx.font = '700 40px -apple-system, BlinkMacSystemFont, sans-serif'
  ctx.fillText(value, x, y + 58)
}

async function loadImage(source: Blob): Promise<HTMLImageElement> {
  const url = URL.createObjectURL(source)
  try {
    const image = new Image()
    image.src = url
    await image.decode()
    return image
  } finally {
    URL.revokeObjectURL(url)
  }
}

function drawCover(
  ctx: CanvasRenderingContext2D,
  image: HTMLImageElement,
  width: number,
  height: number,
) {
  const scale = Math.max(width / image.width, height / image.height)
  const drawWidth = image.width * scale
  const drawHeight = image.height * scale
  ctx.drawImage(
    image,
    (width - drawWidth) / 2,
    (height - drawHeight) / 2,
    drawWidth,
    drawHeight,
  )
}

function drawTag(ctx: CanvasRenderingContext2D, text: string, color: string) {
  ctx.font = '600 26px -apple-system, BlinkMacSystemFont, sans-serif'
  ctx.fillStyle = color
  ctx.fillText(text, 80, 130)
}

function drawFooter(
  ctx: CanvasRenderingContext2D,
  color: string,
  note: string,
) {
  ctx.font = '500 24px -apple-system, BlinkMacSystemFont, sans-serif'
  ctx.fillStyle = color
  ctx.fillText(note, 80, 1835)
}

export async function renderTripImage(
  data: TripImageData,
  variant: TripImageVariant,
  photo?: Blob | null,
): Promise<Blob> {
  const canvas = document.createElement('canvas')
  canvas.width = WIDTH
  canvas.height = HEIGHT
  const ctx = canvas.getContext('2d')
  if (!ctx) throw new Error('Kanvas tidak didukung perangkat ini.')

  ctx.clearRect(0, 0, WIDTH, HEIGHT)
  const dateLabel = formatTripDate(data.startedAt, true)

  if (variant === 'sticker') {
    roundedRect(ctx, 90, 300, 900, 1240, 72)
    ctx.fillStyle = 'rgba(255,255,255,0.96)'
    ctx.fill()
    ctx.strokeStyle = 'rgba(17,17,20,0.10)'
    ctx.lineWidth = 4
    ctx.stroke()

    ctx.fillStyle = '#0066D6'
    ctx.font = '600 26px -apple-system, BlinkMacSystemFont, sans-serif'
    ctx.fillText('MOTOLOG · PERJALANAN', 140, 390)
    ctx.fillStyle = DARK_TEXT
    ctx.font = '700 58px -apple-system, BlinkMacSystemFont, sans-serif'
    drawWrappedText(ctx, data.vehicleName, 140, 475, 800, 66, 2)
    ctx.fillStyle = '#5C5C62'
    ctx.font = '500 26px -apple-system, BlinkMacSystemFont, sans-serif'
    ctx.fillText(dateLabel, 140, 620)

    drawRoute(
      ctx,
      data.points,
      { x: 160, y: 680, width: 760, height: 420 },
      '#0066D6',
      '#5C5C62',
    )

    ctx.fillStyle = '#5C5C62'
    ctx.font = '500 26px -apple-system, BlinkMacSystemFont, sans-serif'
    ctx.fillText('Jarak', 140, 1160)
    ctx.fillStyle = DARK_TEXT
    ctx.font = '700 84px -apple-system, BlinkMacSystemFont, sans-serif'
    ctx.fillText(formatTripDistance(data.distanceM), 140, 1250)

    drawStatColumn(
      ctx,
      'Durasi',
      formatTripDuration(data.durationS),
      140,
      1350,
      DARK_TEXT,
      '#5C5C62',
    )
    drawStatColumn(
      ctx,
      'Rata-rata',
      formatTripSpeed(data.avgSpeedKmh),
      410,
      1350,
      DARK_TEXT,
      '#5C5C62',
    )
    drawStatColumn(
      ctx,
      'Tertinggi',
      formatTripSpeed(data.maxSpeedKmh),
      700,
      1350,
      DARK_TEXT,
      '#5C5C62',
    )
  } else {
    let photoDrawn = false
    if (variant === 'photo' && photo) {
      try {
        const image = await loadImage(photo)
        drawCover(ctx, image, WIDTH, HEIGHT)
        photoDrawn = true
      } catch {
        // fall through to the default gradient when the photo cannot be read
      }
    }
    if (!photoDrawn) {
      const gradient = ctx.createLinearGradient(0, 0, WIDTH, HEIGHT)
      gradient.addColorStop(0, BG)
      gradient.addColorStop(0.55, '#101A2E')
      gradient.addColorStop(1, '#0B1220')
      ctx.fillStyle = gradient
      ctx.fillRect(0, 0, WIDTH, HEIGHT)
    } else {
      const shade = ctx.createLinearGradient(0, 0, 0, HEIGHT)
      shade.addColorStop(0, 'rgba(8,9,11,0.45)')
      shade.addColorStop(0.55, 'rgba(8,9,11,0.25)')
      shade.addColorStop(1, 'rgba(8,9,11,0.88)')
      ctx.fillStyle = shade
      ctx.fillRect(0, 0, WIDTH, HEIGHT)
    }

    const softCircle = ctx.createRadialGradient(820, 380, 40, 820, 380, 420)
    softCircle.addColorStop(0, 'rgba(10,132,255,0.24)')
    softCircle.addColorStop(1, 'rgba(10,132,255,0)')
    ctx.fillStyle = softCircle
    ctx.fillRect(0, 0, WIDTH, HEIGHT)

    drawTag(ctx, 'MOTOLOG · PERJALANAN', ACCENT)
    ctx.fillStyle = TEXT
    ctx.font = '700 66px -apple-system, BlinkMacSystemFont, sans-serif'
    drawWrappedText(ctx, data.vehicleName, 80, 235, 900, 74, 2)
    ctx.fillStyle = SECONDARY
    ctx.font = '500 30px -apple-system, BlinkMacSystemFont, sans-serif'
    ctx.fillText(dateLabel, 80, 330)

    roundedRect(ctx, 80, 400, 920, 800, 48)
    ctx.fillStyle = 'rgba(28,28,30,0.72)'
    ctx.fill()
    ctx.strokeStyle = 'rgba(255,255,255,0.10)'
    ctx.lineWidth = 3
    ctx.stroke()
    drawRoute(
      ctx,
      data.points,
      { x: 140, y: 470, width: 800, height: 660 },
      ACCENT,
      SECONDARY,
    )

    roundedRect(ctx, 80, 1260, 920, 520, 48)
    ctx.fillStyle = variant === 'photo' ? 'rgba(28,28,30,0.88)' : CARD
    ctx.fill()
    ctx.strokeStyle = 'rgba(255,255,255,0.08)'
    ctx.lineWidth = 3
    ctx.stroke()

    ctx.fillStyle = SECONDARY
    ctx.font = '500 28px -apple-system, BlinkMacSystemFont, sans-serif'
    ctx.fillText('Jarak', 130, 1345)
    ctx.fillStyle = TEXT
    ctx.font = '700 92px -apple-system, BlinkMacSystemFont, sans-serif'
    ctx.fillText(formatTripDistance(data.distanceM), 130, 1445)

    drawStatColumn(
      ctx,
      'Durasi',
      formatTripDuration(data.durationS),
      130,
      1560,
      TEXT,
      SECONDARY,
    )
    drawStatColumn(
      ctx,
      'Rata-rata',
      formatTripSpeed(data.avgSpeedKmh),
      420,
      1560,
      TEXT,
      SECONDARY,
    )
    drawStatColumn(
      ctx,
      'Tertinggi',
      formatTripSpeed(data.maxSpeedKmh),
      710,
      1560,
      TEXT,
      SECONDARY,
    )

    drawFooter(ctx, SECONDARY, 'Privasi: 200 m awal & akhir rute disembunyikan')
  }

  return new Promise<Blob>((resolve, reject) => {
    canvas.toBlob((blob) => {
      if (!blob) reject(new Error('Gagal membuat gambar.'))
      else resolve(blob)
    }, 'image/png')
  })
}
