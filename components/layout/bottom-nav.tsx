'use client'

import { FileText, Gauge, History, Loader2, Menu, Plus, Wallet, Wrench } from 'lucide-react'
import Link from 'next/link'
import { usePathname } from 'next/navigation'
import { useState } from 'react'

import { getVehicleDetailWithRules } from '@/actions/maintenance'
import { getVehicle } from '@/actions/vehicles'
import { LogServiceSheet } from '@/components/logs/log-service-sheet'
import { BottomSheet } from '@/components/ui/bottom-sheet'
import { UpdateOdometerSheet } from '@/components/vehicles/update-odometer-sheet'
import type { Vehicle, VehicleDetail } from '@/types'

type QuickActionKey = 'updateKm' | 'logService' | 'document'

export function BottomNav({ vehicleId }: { vehicleId?: string }) {
  const pathname = usePathname()
  const [open, setOpen] = useState(false)
  const [pendingAction, setPendingAction] = useState<QuickActionKey | null>(null)
  const [odometerVehicle, setOdometerVehicle] = useState<Vehicle | null>(null)
  const [serviceDetail, setServiceDetail] = useState<VehicleDetail | null>(null)

  const vehicle = vehicleId ? `/vehicles/${vehicleId}` : '/'
  const tabs = [
    { key: 'garage', label: 'Garasi', href: '/', icon: Gauge },
    { key: 'history', label: 'Riwayat', href: vehicleId ? `${vehicle}/history` : '/', icon: History },
    { key: 'cost', label: 'Biaya', href: vehicleId ? `${vehicle}/analytics` : '/', icon: Wallet },
    { key: 'more', label: 'Lainnya', href: vehicleId ? `${vehicle}/settings` : '/', icon: Menu },
  ]

  const actions: {
    key: QuickActionKey
    label: string
    hint: string
    href: string
    icon: typeof Gauge
  }[] = [
    {
      key: 'updateKm',
      label: 'Update km',
      hint: 'Catat kilometer terbaru',
      href: '/',
      icon: Gauge,
    },
    {
      key: 'logService',
      label: 'Catat servis',
      hint: 'Pilih komponen dan simpan riwayat',
      href: vehicleId ? vehicle : '/',
      icon: Wrench,
    },
    {
      key: 'document',
      label: 'Tambah dokumen',
      hint: 'STNK, plat, asuransi, emisi, SIM',
      href: vehicleId ? `${vehicle}#dokumen` : '/',
      icon: FileText,
    },
  ]

  function isActive(key: string) {
    if (key === 'garage') return pathname === '/'
    if (key === 'history') return /^\/vehicles\/[^/]+(\/history)?$/.test(pathname)
    if (key === 'cost') return pathname.endsWith('/analytics')
    return ['/settings', '/specs', '/fuel', '/prep'].some((suffix) =>
      pathname.endsWith(suffix),
    )
  }

  async function runAction(key: QuickActionKey) {
    if (!vehicleId) return
    setPendingAction(key)
    if (key === 'updateKm') {
      const nextVehicle = await getVehicle(vehicleId)
      setPendingAction(null)
      if (nextVehicle) {
        setOpen(false)
        setOdometerVehicle(nextVehicle)
      }
    } else if (key === 'logService') {
      const detail = await getVehicleDetailWithRules(vehicleId)
      setPendingAction(null)
      if (detail) {
        setOpen(false)
        setServiceDetail(detail)
      }
    }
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
              <Plus className="size-7" aria-hidden="true" />
            </button>
          </div>

          {tabs.slice(2).map((tab) => (
            <NavLink key={tab.key} tab={tab} active={isActive(tab.key)} />
          ))}
        </div>
      </nav>

      <BottomSheet
        open={open}
        onOpenChange={(next) => {
          if (!pendingAction) setOpen(next)
        }}
        title="Aksi cepat"
        description={
          vehicleId ? undefined : 'Pilih kendaraan terlebih dahulu untuk aksi tertentu.'
        }
      >
        <ul className="grid grid-cols-1 gap-2">
          {actions.map((action) => {
            const Icon = action.icon
            const content = (
              <>
                <span className="grid size-11 shrink-0 place-items-center rounded-xl bg-primary/15 text-primary">
                  {pendingAction === action.key ? (
                    <Loader2 className="size-5 animate-spin" aria-hidden="true" />
                  ) : (
                    <Icon className="size-5" aria-hidden="true" />
                  )}
                </span>
                <span>
                  <span className="block text-base font-medium">{action.label}</span>
                  <span className="block text-base text-muted-foreground">
                    {action.hint}
                  </span>
                </span>
              </>
            )

            if (!vehicleId || action.key === 'document') {
              return (
                <li key={action.key}>
                  <Link
                    href={action.href}
                    onClick={() => setOpen(false)}
                    className="flex min-h-14 items-center gap-3 rounded-2xl border border-border p-3 transition-colors duration-150 hover:bg-muted"
                  >
                    {content}
                  </Link>
                </li>
              )
            }

            return (
              <li key={action.key}>
                <button
                  type="button"
                  disabled={pendingAction != null}
                  onClick={() => void runAction(action.key)}
                  className="flex min-h-14 w-full items-center gap-3 rounded-2xl border border-border p-3 text-left transition-colors duration-150 hover:bg-muted disabled:opacity-60"
                >
                  {content}
                </button>
              </li>
            )
          })}
        </ul>
      </BottomSheet>

      {odometerVehicle ? (
        <UpdateOdometerSheet
          open={odometerVehicle != null}
          onOpenChange={(next) => {
            if (!next) setOdometerVehicle(null)
          }}
          vehicleId={odometerVehicle.id}
          vehicleName={odometerVehicle.name}
          currentOdometer={odometerVehicle.current_odometer}
        />
      ) : null}

      {serviceDetail ? (
        <LogServiceSheet
          open={serviceDetail != null}
          onOpenChange={(next) => {
            if (!next) setServiceDetail(null)
          }}
          vehicleId={serviceDetail.vehicle.id}
          currentOdometer={serviceDetail.vehicle.current_odometer}
          parts={serviceDetail.parts}
        />
      ) : null}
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
