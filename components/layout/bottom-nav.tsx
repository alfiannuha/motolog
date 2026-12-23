'use client'

import { Gauge, History, Menu, Plus, Wallet, Wrench, FileText } from 'lucide-react'
import Link from 'next/link'
import { usePathname } from 'next/navigation'
import { useState } from 'react'

import { BottomSheet } from '@/components/ui/bottom-sheet'

export function BottomNav({ vehicleId }: { vehicleId?: string }) {
  const pathname = usePathname()
  const [open, setOpen] = useState(false)

  const vehicle = vehicleId ? `/vehicles/${vehicleId}` : '/'
  const tabs = [
    { key: 'garage', label: 'Garasi', href: '/', icon: Gauge },
    { key: 'history', label: 'Riwayat', href: vehicle, icon: History },
    { key: 'cost', label: 'Biaya', href: vehicleId ? `${vehicle}/analytics` : '/', icon: Wallet },
    { key: 'more', label: 'Lainnya', href: vehicleId ? `${vehicle}/settings` : '/', icon: Menu },
  ]

  const actions = [
    {
      label: 'Update km',
      hint: 'Catat kilometer terbaru',
      href: '/',
      icon: Gauge,
    },
    {
      label: 'Catat servis',
      hint: 'Simpan riwayat servis',
      href: vehicleId ? vehicle : '/',
      icon: Wrench,
    },
    {
      label: 'Tambah dokumen',
      hint: 'Dokumen kendaraan',
      href: vehicleId ? `${vehicle}/specs` : '/',
      icon: FileText,
    },
  ]

  function isActive(key: string) {
    if (key === 'garage') return pathname === '/'
    if (key === 'history') return pathname.startsWith('/vehicles/') && !pathname.endsWith('/analytics') && !pathname.endsWith('/settings')
    if (key === 'cost') return pathname.endsWith('/analytics')
    return pathname.endsWith('/settings') || pathname.endsWith('/specs') || pathname.endsWith('/fuel') || pathname.endsWith('/prep')
  }

  return (
    <>
      <nav
        aria-label="Navigasi utama"
        className="safe-bottom-nav fixed inset-x-0 bottom-0 z-40 border-t border-border bg-card/95 backdrop-blur print:hidden"
      >
        <div className="mx-auto grid max-w-xl grid-cols-5 items-center px-2">
          {tabs.slice(0, 2).map((tab) => (
            <NavLink key={tab.key} tab={tab} active={isActive(tab.key)} />
          ))}

          <div className="flex justify-center">
            <button
              type="button"
              onClick={() => setOpen(true)}
              aria-label="Aksi cepat"
              className="-mt-6 grid size-14 place-items-center rounded-full bg-primary text-primary-foreground shadow-lg transition-transform duration-150 active:scale-95"
            >
              <Plus className="size-7" />
            </button>
          </div>

          {tabs.slice(2).map((tab) => (
            <NavLink key={tab.key} tab={tab} active={isActive(tab.key)} />
          ))}
        </div>
      </nav>

      <BottomSheet
        open={open}
        onOpenChange={setOpen}
        title="Aksi cepat"
        description={vehicleId ? undefined : 'Pilih kendaraan terlebih dahulu untuk aksi tertentu.'}
      >
        <ul className="grid grid-cols-1 gap-2">
          {actions.map((action) => {
            const Icon = action.icon
            return (
              <li key={action.label}>
                <Link
                  href={action.href}
                  onClick={() => setOpen(false)}
                  className="flex min-h-14 items-center gap-3 rounded-2xl border border-border p-3 transition-colors duration-150 hover:bg-muted"
                >
                  <span className="grid size-11 shrink-0 place-items-center rounded-xl bg-primary/15 text-primary">
                    <Icon className="size-5" />
                  </span>
                  <span>
                    <span className="block text-base font-medium">{action.label}</span>
                    <span className="block text-base text-muted-foreground">{action.hint}</span>
                  </span>
                </Link>
              </li>
            )
          })}
        </ul>
      </BottomSheet>
    </>
  )
}

function NavLink({
  tab,
  active,
}: {
  tab: { key: string; label: string; href: string; icon: typeof Gauge }
  active: boolean
}) {
  const Icon = tab.icon
  return (
    <Link
      href={tab.href}
      aria-current={active ? 'page' : undefined}
      className={`flex min-h-12 flex-col items-center justify-center gap-0.5 rounded-xl px-1 py-1.5 text-xs font-medium transition-colors duration-150 ${
        active ? 'text-primary' : 'text-muted-foreground hover:text-foreground'
      }`}
    >
      <Icon className="size-5" aria-hidden="true" />
      {tab.label}
    </Link>
  )
}
