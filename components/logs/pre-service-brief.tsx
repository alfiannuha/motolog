'use client'

import { Check, ClipboardCopy, Printer } from 'lucide-react'
import { useState } from 'react'

import { buildMechanicBriefText } from '@/lib/checklist'
import type { PreServiceBrief } from '@/lib/checklist'
import { Badge } from '@/components/ui/badge'
import { formatKm } from '@/lib/utils'

const STATUS_BADGE: Record<string, string> = {
  critical: 'bg-overdue/15 text-overdue',
  warning: 'bg-due/10 text-due',
}

function remaining(km: number | null, days: number | null): string {
  if (km != null) {
    return km >= 0 ? `Sisa ${formatKm(km)}` : `Lewat ${formatKm(Math.abs(km))}`
  }
  if (days != null) {
    return days >= 0 ? `Sisa ${days} hari` : `Lewat ${Math.abs(days)} hari`
  }
  return '-'
}

export function PreServiceBriefPanel({
  vehicleLabel,
  brief,
}: {
  vehicleLabel: string
  brief: PreServiceBrief
}) {
  const [copied, setCopied] = useState(false)

  async function copyBrief() {
    const text = buildMechanicBriefText(vehicleLabel, brief)
    try {
      await navigator.clipboard.writeText(text)
      setCopied(true)
      setTimeout(() => setCopied(false), 2000)
    } catch {
      setCopied(false)
    }
  }

  return (
    <div className="grid grid-cols-1 gap-6">
      <section className="rounded-2xl border border-border  p-5  bg-card">
        <div className="flex flex-wrap items-start justify-between gap-3 print:hidden">
          <div>
            <h1 className="text-lg font-semibold">Persiapan Servis</h1>
            <p className="text-base text-muted-foreground">
              Brief siap tunjukkan ke mekanik sebelum pengerjaan.
            </p>
          </div>
          <div className="flex flex-wrap gap-2">
            <button
              type="button"
              onClick={copyBrief}
              className="flex min-h-9 items-center gap-1.5 rounded-lg border border-border px-2.5 py-1.5 text-xs font-medium hover:bg-muted"
            >
              {copied ? (
                <Check className="size-3.5" />
              ) : (
                <ClipboardCopy className="size-3.5" />
              )}
              {copied ? 'Tersalin' : 'Salin Brief'}
            </button>
            <button
              type="button"
              onClick={() => window.print()}
              className="flex min-h-9 items-center gap-1.5 rounded-lg bg-primary px-2.5 py-1.5 text-xs font-medium text-primary-foreground hover:opacity-90 "
            >
              <Printer className="size-3.5" />
              Print / Simpan PDF
            </button>
          </div>
        </div>

        <h2 className="mt-5 text-base font-semibold uppercase tracking-wide text-muted-foreground">
          Wajib Ganti / Periksa
        </h2>
        {brief.parts.length === 0 ? (
          <p className="mt-2 text-base text-muted-foreground">
            Tidak ada komponen yang mendesak saat ini.
          </p>
        ) : (
          <ul className="mt-2 grid grid-cols-1 gap-2">
            {brief.parts.map((item) => (
              <li
                key={item.partName}
                className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-border px-3 py-2 "
              >
                <span className="flex min-w-0 flex-1 items-center gap-2">
                  <input
                    type="checkbox"
                    aria-label={item.partName}
                    className="size-4 shrink-0"
                  />
                  <span className="min-w-0 break-words text-base font-medium">
                    {item.partName}
                  </span>
                </span>
                <span className="flex flex-wrap items-center gap-2">
                  <span className="text-xs text-muted-foreground">
                    {remaining(item.remainingKm, item.remainingDays)}
                  </span>
                  <Badge
                    className={`text-[10px] font-semibold uppercase ${
                      STATUS_BADGE[item.status] ?? ''
                    }`}
                  >
                    {item.status === 'critical' ? 'Overdue' : 'Segera'}
                  </Badge>
                </span>
              </li>
            ))}
          </ul>
        )}

        <h2 className="mt-6 text-base font-semibold uppercase tracking-wide text-muted-foreground">
          Keluhan untuk Dicek
        </h2>
        {brief.complaints.length === 0 ? (
          <p className="mt-2 text-base text-muted-foreground">Tidak ada keluhan tercatat.</p>
        ) : (
          <ul className="mt-2 grid grid-cols-1 gap-2">
            {brief.complaints.map((complaint) => (
              <li
                key={complaint.id}
                className="flex items-start gap-2 rounded-lg border border-border px-3 py-2 text-base "
              >
                <input
                  type="checkbox"
                  aria-label={complaint.title}
                  className="mt-0.5 size-4 shrink-0"
                />
                <span>{complaint.title}</span>
              </li>
            ))}
          </ul>
        )}

        <p className="mt-6 border-t border-border pt-3 text-xs text-muted-foreground ">
          Dibuat otomatis oleh MotoLog · Mohon konfirmasi estimasi biaya sebelum
          pengerjaan.
        </p>
      </section>
    </div>
  )
}
