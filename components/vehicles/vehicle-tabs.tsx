import Link from 'next/link'

const TABS = [
  { key: 'health', label: 'Health', href: '' },
  { key: 'prep', label: 'Persiapan', href: '/prep' },
  { key: 'specs', label: 'Spesifikasi', href: '/specs' },
  { key: 'fuel', label: 'BBM', href: '/fuel' },
  { key: 'analytics', label: 'Analytics', href: '/analytics' },
  { key: 'settings', label: 'Pengaturan', href: '/settings' },
] as const

export function VehicleTabs({
  vehicleId,
  active,
}: {
  vehicleId: string
  active:
    | 'health'
    | 'prep'
    | 'specs'
    | 'fuel'
    | 'analytics'
    | 'settings'
}) {
  return (
    <nav className="mb-6 flex gap-1 overflow-x-auto rounded-xl border border-border bg-card p-1">
      {TABS.map((tab) => {
        const isActive = tab.key === active
        return (
          <Link
            key={tab.key}
            href={`/vehicles/${vehicleId}${tab.href}`}
            aria-current={isActive ? 'page' : undefined}
            className={`min-h-9 shrink-0 flex-1 rounded-lg px-2.5 py-1.5 text-center text-sm font-medium transition-colors duration-150 ${
              isActive
                ? 'bg-primary text-primary-foreground'
                : 'text-muted-foreground hover:bg-muted hover:text-foreground'
            }`}
          >
            {tab.label}
          </Link>
        )
      })}
    </nav>
  )
}
