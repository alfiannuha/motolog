import { splitRouteSegments } from '@/lib/trip'
import type { TripPoint } from '@/lib/trip'
import { cn } from '@/lib/utils'

const WIDTH = 320
const HEIGHT = 180
const PADDING = 26

function projectPoints(points: TripPoint[]) {
  if (points.length === 0) return []
  const meanLat =
    points.reduce((sum, point) => sum + point.lat, 0) / points.length
  const cosLat = Math.cos((meanLat * Math.PI) / 180)
  const raw = points.map((point) => ({
    x: point.lng * cosLat,
    y: -point.lat,
  }))
  const minX = Math.min(...raw.map((point) => point.x))
  const maxX = Math.max(...raw.map((point) => point.x))
  const minY = Math.min(...raw.map((point) => point.y))
  const maxY = Math.max(...raw.map((point) => point.y))
  const rawWidth = maxX - minX
  const rawHeight = maxY - minY
  const availableWidth = WIDTH - PADDING * 2
  const availableHeight = HEIGHT - PADDING * 2
  const scale = Math.min(
    rawWidth > 0 ? availableWidth / rawWidth : Infinity,
    rawHeight > 0 ? availableHeight / rawHeight : Infinity,
  )
  const safeScale = Number.isFinite(scale) && scale > 0 ? scale : 1
  const offsetX = (WIDTH - rawWidth * safeScale) / 2 - minX * safeScale
  const offsetY = (HEIGHT - rawHeight * safeScale) / 2 - minY * safeScale
  return raw.map((point) => ({
    x: point.x * safeScale + offsetX,
    y: point.y * safeScale + offsetY,
  }))
}

export function RouteMap({
  points,
  className,
  emptyLabel = 'Rute disembunyikan demi privasi',
}: {
  points: TripPoint[]
  className?: string
  emptyLabel?: string
}) {
  const projected = projectPoints(points)
  const segments = splitRouteSegments(points)
  const polylines: string[] = []
  let cursor = 0
  for (const segment of segments) {
    const coords = projected
      .slice(cursor, cursor + segment.length)
      .map((point) => `${point.x.toFixed(1)},${point.y.toFixed(1)}`)
    cursor += segment.length
    if (coords.length > 1) polylines.push(coords.join(' '))
  }

  const start = projected[0]
  const end = projected.at(-1)
  const hasRoute = points.length >= 2

  return (
    <div
      className={cn(
        'relative overflow-hidden bg-muted/40 text-muted-foreground',
        className,
      )}
    >
      <svg
        role="img"
        aria-label={hasRoute ? 'Peta rute perjalanan' : emptyLabel}
        viewBox={`0 0 ${WIDTH} ${HEIGHT}`}
        preserveAspectRatio="xMidYMid slice"
        className="size-full"
      >
        <title>{hasRoute ? 'Peta rute perjalanan' : emptyLabel}</title>
        <g stroke="var(--border)" strokeWidth="0.5" aria-hidden="true">
          {Array.from({ length: 7 }, (_, index) => (
            <line
              key={`v${index}`}
              x1={(index + 1) * (WIDTH / 8)}
              y1="0"
              x2={(index + 1) * (WIDTH / 8)}
              y2={HEIGHT}
            />
          ))}
          {Array.from({ length: 4 }, (_, index) => (
            <line
              key={`h${index}`}
              x1="0"
              y1={(index + 1) * (HEIGHT / 5)}
              x2={WIDTH}
              y2={(index + 1) * (HEIGHT / 5)}
            />
          ))}
        </g>

        {hasRoute ? (
          <>
            {polylines.map((line, index) => (
              <polyline
                key={index}
                points={line}
                fill="none"
                stroke="var(--primary)"
                strokeWidth="3.5"
                strokeLinecap="round"
                strokeLinejoin="round"
                vectorEffect="non-scaling-stroke"
              />
            ))}
            {start ? (
              <circle
                cx={start.x}
                cy={start.y}
                r="5"
                fill="var(--safe)"
                stroke="var(--card)"
                strokeWidth="2"
              />
            ) : null}
            {end && end !== start ? (
              <circle
                cx={end.x}
                cy={end.y}
                r="5"
                fill="var(--primary)"
                stroke="var(--card)"
                strokeWidth="2"
              />
            ) : null}
          </>
        ) : (
          <text
            x={WIDTH / 2}
            y={HEIGHT / 2 + 4}
            textAnchor="middle"
            fontSize="10"
            fill="var(--muted-foreground)"
          >
            {emptyLabel}
          </text>
        )}
      </svg>
    </div>
  )
}
