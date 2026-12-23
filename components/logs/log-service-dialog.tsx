'use client'

import { Wrench } from 'lucide-react'
import { useState } from 'react'

import { LogServiceSheet } from '@/components/logs/log-service-sheet'
import { Button } from '@/components/ui/button'
import type { PartStatus } from '@/types'

export function LogServiceButton({
  vehicleId,
  currentOdometer,
  parts,
}: {
  vehicleId: string
  currentOdometer: number
  parts: PartStatus[]
}) {
  const [open, setOpen] = useState(false)

  return (
    <>
      <Button type="button" onClick={() => setOpen(true)}>
        <Wrench className="size-4" aria-hidden="true" />
        Log Servis Baru
      </Button>
      {open ? (
        <LogServiceSheet
          open
          onOpenChange={(next) => {
            if (!next) setOpen(false)
          }}
          vehicleId={vehicleId}
          currentOdometer={currentOdometer}
          parts={parts}
        />
      ) : null}
    </>
  )
}
