import { NextResponse, type NextRequest } from 'next/server'

import { ACCESS_COOKIE, isValidAccessToken } from '@/lib/access'

// The web UI is gone: Next.js now only serves the API used by the Flutter app.
// /api/mobile checks its own PIN bearer token; other routes accept the same
// bearer token or the legacy access cookie.
export async function proxy(request: NextRequest) {
  const { pathname } = request.nextUrl
  if (pathname === '/api/push/check' || pathname === '/api/mobile') {
    return NextResponse.next()
  }

  const bearer = request.headers.get('authorization') ?? ''
  const token = bearer.startsWith('Bearer ')
    ? bearer.slice(7)
    : request.cookies.get(ACCESS_COOKIE)?.value
  if (!isValidAccessToken(token)) {
    return Response.json({ error: 'Unauthorized' }, { status: 401 })
  }

  return NextResponse.next()
}

export const config = {
  matcher: ['/api/:path*'],
}
