export type ShareImageResult = 'shared' | 'downloaded' | 'cancelled'

type WebShareNavigator = Navigator & {
  canShare?: (data: ShareData & { files?: File[] }) => boolean
  share?: (data: ShareData & { files?: File[] }) => Promise<void>
}

export async function shareOrDownloadImage(
  blob: Blob,
  filename: string,
  title: string,
  text: string,
): Promise<ShareImageResult> {
  const file = new File([blob], filename, { type: 'image/png' })
  const nav = navigator as WebShareNavigator
  const data = { files: [file], title, text }

  if (nav.share && (!nav.canShare || nav.canShare(data))) {
    try {
      await nav.share(data)
      return 'shared'
    } catch (error) {
      if (error instanceof Error && error.name === 'AbortError') {
        return 'cancelled'
      }
      // fall through to download when the platform rejects file sharing
    }
  }

  const url = URL.createObjectURL(blob)
  try {
    const anchor = document.createElement('a')
    anchor.href = url
    anchor.download = filename
    anchor.rel = 'noopener'
    document.body.appendChild(anchor)
    anchor.click()
    anchor.remove()
  } finally {
    URL.revokeObjectURL(url)
  }
  return 'downloaded'
}
