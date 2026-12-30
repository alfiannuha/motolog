import { getPublicRideShare } from '@/actions/ride-sharing'

function escapeHtml(value: string): string {
  return value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;')
}

function formatKm(meters: number): string {
  const value = Math.max(0, meters)
  if (value < 1000) return `${Math.round(value)} m`
  const km = value / 1000
  return `${km >= 100 ? km.toFixed(0) : km.toFixed(1).replace('.', ',')} km`
}

function formatDuration(seconds: number): string {
  const total = Math.max(0, Math.round(seconds))
  const hours = Math.floor(total / 3600)
  const minutes = Math.floor((total % 3600) / 60)
  const rest = total % 60
  if (hours > 0) return `${hours} j ${minutes} m`
  if (minutes > 0) return `${minutes} m ${rest} d`
  return `${rest} d`
}

function errorPage(status: number, title: string, message: string): Response {
  const html = `<!doctype html><html lang="id"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex">
<title>${escapeHtml(title)}</title>
<style>body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;background:#0B0D10;color:#F4F5F7;font-family:system-ui,sans-serif;padding:24px}main{max-width:360px;text-align:center}p{color:#9299A4}</style>
</head><body><main><h1>${escapeHtml(title)}</h1><p>${escapeHtml(message)}</p></main></body></html>`
  return new Response(html, {
    status,
    headers: {
      'content-type': 'text/html; charset=utf-8',
      'cache-control': 'no-store',
      'x-content-type-options': 'nosniff',
      'referrer-policy': 'no-referrer',
    },
  })
}

export async function GET(
  request: Request,
  context: { params: Promise<{ token: string }> },
) {
  const { token } = await context.params
  const url = new URL(request.url)
  const accept = request.headers.get('accept') ?? ''
  const wantsJson =
    url.searchParams.get('format') === 'json' ||
    (accept.includes('application/json') && !accept.includes('text/html'))

  const result = await getPublicRideShare(token)
  if (result.status !== 'ok') {
    if (wantsJson) {
      return Response.json(
        { ok: false, error: result.status },
        {
          status:
            result.status === 'revoked' || result.status === 'expired'
              ? 410
              : 404,
          headers: { 'cache-control': 'no-store' },
        },
      )
    }
    if (result.status === 'revoked') {
      return errorPage(410, 'Tautan dicabut', 'Rute ini tidak lagi dibagikan.')
    }
    if (result.status === 'expired') {
      return errorPage(410, 'Tautan kedaluwarsa', 'Masa berlaku tautan ini sudah habis.')
    }
    return errorPage(404, 'Tautan tidak ditemukan', 'Rute tidak tersedia atau bersifat privat.')
  }

  if (wantsJson) {
    return Response.json(
      { ok: true, data: result.share },
      {
        headers: {
          'cache-control': 'no-store',
          'x-content-type-options': 'nosniff',
          'referrer-policy': 'no-referrer',
        },
      },
    )
  }

  const share = result.share
  const title = escapeHtml(share.title)
  const safeJson = JSON.stringify(share.route_points).replaceAll('<', '\\u003c')
  const date = new Date(share.started_at)
  const dateText = Number.isNaN(date.getTime())
    ? '-'
    : new Intl.DateTimeFormat('id-ID', {
        day: 'numeric',
        month: 'short',
        year: 'numeric',
        timeZone: 'Asia/Jakarta',
      }).format(date)
  const stats = [
    ['Jarak', formatKm(share.distance_m)],
    ['Durasi', formatDuration(share.duration_s)],
    ['Rata-rata', `${Math.round(share.avg_speed_kmh)} km/j`],
    ['Tertinggi', `${Math.round(share.max_speed_kmh)} km/j`],
  ]
    .map(
      ([label, value]) =>
        `<div class="stat"><span>${escapeHtml(label)}</span><strong>${escapeHtml(value)}</strong></div>`,
    )
    .join('')

  const html = `<!doctype html><html lang="id"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex">
<title>${title} · MotoLog</title>
<link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">
<style>
*{box-sizing:border-box}body{margin:0;background:#0B0D10;color:#F4F5F7;font-family:system-ui,-apple-system,sans-serif}
header{padding:20px 20px 12px}h1{margin:0 0 4px;font-size:22px}header p{margin:0;color:#9299A4;font-size:13px}
#map{height:52vh;min-height:300px;background:#15191F}
.stats{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;padding:14px 16px}
.stat{background:#15191F;border:1px solid #232A33;border-radius:14px;padding:10px 8px;text-align:center}
.stat span{display:block;font-size:11px;color:#9299A4}.stat strong{font-size:14px;white-space:nowrap}
footer{padding:4px 20px 24px;color:#626B77;font-size:12px}
.notice{margin:0 16px;padding:10px 12px;border-radius:12px;background:#15191F;color:#9299A4;font-size:12px}
@media(max-width:420px){.stats{grid-template-columns:repeat(2,1fr)}}
</style></head><body>
<header><h1>${title}</h1><p>${escapeHtml(dateText)} · MotoLog</p></header>
<div id="map"></div>
<div class="stats">${stats}</div>
<p class="notice">${share.hide_endpoints ? 'Titik awal dan akhir disembunyikan untuk privasi.' : 'Rute ditampilkan lengkap seperti tersimpan.'} Perkiraan ketinggian dan jumlah berhenti tidak tersedia.</p>
<footer>Dibagikan lewat MotoLog</footer>
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
<script>
const points=${safeJson};
const map=L.map('map',{zoomControl:true});
L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png',{maxZoom:19,attribution:'© OpenStreetMap'}).addTo(map);
const coords=points.map(p=>[p.lat,p.lng]);
if(coords.length>0){
  const line=L.polyline(coords,{color:'#FF6B2C',weight:5,opacity:0.9}).addTo(map);
  map.fitBounds(line.getBounds(),{padding:[24,24]});
}
</script></body></html>`

  return new Response(html, {
    headers: {
      'content-type': 'text/html; charset=utf-8',
      'cache-control': 'no-store',
      'x-content-type-options': 'nosniff',
      'referrer-policy': 'no-referrer',
    },
  })
}
