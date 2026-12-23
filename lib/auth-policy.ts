export function allowedEmails(): string[] {
  return (process.env.AUTH_ALLOWED_EMAIL ?? '')
    .split(',')
    .map((email) => email.trim().toLowerCase())
    .filter(Boolean)
}

export function isAllowedEmail(email: string | null | undefined): boolean {
  if (!email) return false
  const list = allowedEmails()
  return list.length > 0 && list.includes(email.toLowerCase())
}
