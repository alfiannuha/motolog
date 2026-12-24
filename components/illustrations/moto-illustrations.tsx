import type { ReactNode } from 'react'

import { cn } from '@/lib/utils'

function Frame({
  className,
  children,
}: {
  className?: string
  children: ReactNode
}) {
  return (
    <svg
      viewBox="0 0 280 180"
      fill="none"
      aria-hidden="true"
      className={cn('h-auto w-[260px] max-w-full', className)}
    >
      {children}
    </svg>
  )
}

export function GarageIllustration({ className }: { className?: string }) {
  return (
    <Frame className={className}>
      <ellipse cx="140" cy="158" rx="108" ry="10" className="fill-muted" />
      <path
        d="M26 64 140 16l114 48"
        className="stroke-foreground/25"
        strokeWidth="4"
        strokeLinecap="round"
      />
      <path
        d="M40 62v86M240 62v86"
        className="stroke-foreground/20"
        strokeWidth="3"
        strokeLinecap="round"
      />
      <path
        d="M52 64h176"
        className="stroke-border"
        strokeWidth="2"
        strokeDasharray="4 6"
      />
      <circle
        cx="140"
        cy="72"
        r="6"
        className="fill-primary/20 stroke-primary"
        strokeWidth="2.5"
      />
      <path d="M140 78v10" className="stroke-primary" strokeWidth="2.5" strokeLinecap="round" />

      <circle cx="86" cy="134" r="26" className="stroke-foreground" strokeWidth="4" />
      <circle cx="86" cy="134" r="10" className="fill-muted stroke-border" strokeWidth="2" />
      <circle cx="194" cy="134" r="26" className="stroke-foreground" strokeWidth="4" />
      <circle cx="194" cy="134" r="10" className="fill-muted stroke-border" strokeWidth="2" />
      <path
        d="M86 134l24-36h34l22 36"
        className="stroke-foreground"
        strokeWidth="4"
        strokeLinejoin="round"
        strokeLinecap="round"
      />
      <path d="M112 98h34" className="stroke-foreground" strokeWidth="4" strokeLinecap="round" />
      <path
        d="M124 98 150 76h22"
        className="stroke-foreground"
        strokeWidth="4"
        strokeLinejoin="round"
        strokeLinecap="round"
      />
      <path
        d="M146 98c16 0 28 8 32 22h-16c-4-8-10-12-20-12"
        className="fill-primary/20 stroke-primary"
        strokeWidth="3.5"
        strokeLinejoin="round"
      />
      <path d="M106 90c6-8 16-10 26-8" className="stroke-primary" strokeWidth="4" strokeLinecap="round" />
      <path
        d="M176 126h20l8-10"
        className="stroke-foreground"
        strokeWidth="4"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      <path
        d="M28 98h18M22 112h14M32 126h10"
        className="stroke-primary/50"
        strokeWidth="3"
        strokeLinecap="round"
      />
    </Frame>
  )
}

export function EmptyRoadIllustration({ className }: { className?: string }) {
  return (
    <Frame className={className}>
      <ellipse cx="140" cy="160" rx="108" ry="9" className="fill-muted" />
      <path d="M32 86h216" className="stroke-border" strokeWidth="2" strokeLinecap="round" />
      <path d="M106 86h68l54 66H52l54-66Z" className="fill-muted" />
      <path
        d="M140 92v14M140 118v18M140 148v6"
        className="stroke-primary"
        strokeWidth="4"
        strokeLinecap="round"
      />
      <path d="M58 152V96" className="stroke-foreground" strokeWidth="4" strokeLinecap="round" />
      <rect
        x="34"
        y="58"
        width="48"
        height="40"
        rx="9"
        className="fill-card stroke-foreground"
        strokeWidth="3"
      />
      <path
        d="M46 78h24M52 70h12"
        className="stroke-primary"
        strokeWidth="3.5"
        strokeLinecap="round"
      />
      <path
        d="M186 60c14-10 30-4 32 8"
        className="stroke-foreground/25"
        strokeWidth="3"
        strokeLinecap="round"
      />
      <circle cx="222" cy="72" r="3" className="fill-primary/60" />
      <circle cx="200" cy="48" r="2.5" className="fill-primary/40" />
    </Frame>
  )
}

export function NotFoundIllustration({ className }: { className?: string }) {
  return (
    <Frame className={className}>
      <ellipse cx="140" cy="160" rx="100" ry="9" className="fill-muted" />
      <path d="M140 152V92" className="stroke-foreground" strokeWidth="5" strokeLinecap="round" />
      <path d="M110 154h60" className="stroke-foreground" strokeWidth="5" strokeLinecap="round" />
      <g transform="rotate(-7 140 68)">
        <rect
          x="94"
          y="26"
          width="92"
          height="82"
          rx="18"
          className="fill-card stroke-foreground"
          strokeWidth="4"
        />
        <path
          d="M129 54c2-10 10-16 20-16 11 0 19 7 19 17 0 8-4 12-10 16-5 3-7 6-7 11"
          className="stroke-primary"
          strokeWidth="5"
          strokeLinecap="round"
        />
        <circle cx="151" cy="91" r="3.5" className="fill-primary" />
      </g>
      <path
        d="M196 132l14 14M210 132l-14 14"
        className="stroke-primary/60"
        strokeWidth="4"
        strokeLinecap="round"
      />
      <circle cx="66" cy="54" r="4" className="fill-primary/40" />
      <circle cx="216" cy="44" r="3" className="fill-primary/30" />
    </Frame>
  )
}
