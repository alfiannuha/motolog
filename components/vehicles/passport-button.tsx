import { FileText } from 'lucide-react'

export function PassportButton({ vehicleId }: { vehicleId: string }) {
  return (
    <a
      href={`/api/vehicles/${vehicleId}/passport`}
      download
      className="flex min-h-9 items-center gap-2 rounded-lg border border-border px-3 py-1.5 text-sm font-medium hover:bg-muted"
    >
      <FileText className="size-4" />
      Vehicle Passport
    </a>
  )
}
