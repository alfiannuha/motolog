import { NextResponse, type NextRequest } from 'next/server'

import { ACCESS_COOKIE, isValidAccessToken } from '@/lib/access'

export async function proxy(request: NextRequest) {
  const { pathname } = request.nextUrl
  if (pathname === '/api/push/check') return NextResponse.next()
  // /api/mobile/route.ts checks its own PIN bearer token for the Flutter app.
  if (pathname === '/api/mobile') return NextResponse.next()

  const unlocked = isValidAccessToken(request.cookies.get(ACCESS_COOKIE)?.value)

  if (pathname === '/pin') {
    if (unlocked) {
      const url = request.nextUrl.clone()
      url.pathname = '/'
      url.search = ''
      return NextResponse.redirect(url)
    }
    return NextResponse.next()
  }

  if (!unlocked) {
    if (pathname.startsWith('/api/')) {
      return Response.json({ error: 'Unauthorized' }, { status: 401 })
    }
    const url = request.nextUrl.clone()
    url.pathname = '/pin'
    url.search = ''
    return NextResponse.redirect(url)
  }

  return NextResponse.next()
}

export const config = {
  matcher: [
    '/((?!_next/static|_next/image|favicon.ico|apple-icon|icons/|sw.js|offline.html|manifest.webmanifest|robots.txt).*)',
  ],
}
