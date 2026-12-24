'use client'

import { AlertTriangle, Loader2, Trash2 } from 'lucide-react'
import { useState, useTransition } from 'react'

import { deleteVehicle } from '@/actions/vehicles'
import { FormError } from '@/components/ui/form-error'
import {
  AlertDialog,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogMedia,
  AlertDialogTitle,
  AlertDialogTrigger,
} from '@/components/ui/alert-dialog'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'

export function DeleteVehicleDialog({
  vehicleId,
  vehicleName,
  licensePlate,
}: {
  vehicleId: string
  vehicleName: string
  licensePlate: string
}) {
  const [open, setOpen] = useState(false)
  const [confirmText, setConfirmText] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [pending, startTransition] = useTransition()

  const unlocked =
    confirmText.trim().toLowerCase() === licensePlate.trim().toLowerCase()

  function changeOpen(next: boolean) {
    if (pending) return
    setOpen(next)
    if (!next) {
      setConfirmText('')
      setError(null)
    }
  }

  function remove() {
    if (!unlocked) return
    setError(null)
    startTransition(async () => {
      try {
        const result = await deleteVehicle(vehicleId)
        if (result && !result.ok) setError(result.error)
      } catch {
        setError('Tidak dapat terhubung. Periksa koneksi lalu coba lagi.')
      }
    })
  }

  return (
    <section className="rounded-2xl border border-red-200 bg-red-50/50 p-5 dark:border-red-500/20 dark:bg-red-500/5">
      <h2 className="flex items-center gap-2 font-semibold text-overdue text-overdue">
        <AlertTriangle className="size-4" />
        Zona Berbahaya
      </h2>
      <p className="mt-1 text-base text-muted-foreground ">
        Menghapus kendaraan bersifat permanen. Seluruh riwayat servis, log BBM,
        catatan ban &amp; aki, serta foto nota akan ikut terhapus dan tidak dapat
        dikembalikan.
      </p>

      <AlertDialog open={open} onOpenChange={changeOpen}>
        <AlertDialogTrigger asChild>
          <Button
            type="button"
            className="mt-4 bg-red-600 text-white hover:bg-red-700"
          >
            <Trash2 className="size-4" />
            Hapus Kendaraan
          </Button>
        </AlertDialogTrigger>

        <AlertDialogContent>
          <AlertDialogHeader>
            <AlertDialogMedia className="bg-overdue/15 text-overdue">
              <AlertTriangle />
            </AlertDialogMedia>
            <AlertDialogTitle className="text-overdue text-overdue">
              Hapus {vehicleName}?
            </AlertDialogTitle>
            <AlertDialogDescription>
              Tindakan ini <strong>permanen</strong>. Semua data servis, BBM,
              ban, aki, dan foto nota milik kendaraan ini akan dihapus.
            </AlertDialogDescription>
          </AlertDialogHeader>

          <div className="grid grid-cols-1 gap-2">
            <Label htmlFor="delete-confirm" className="text-base font-normal">
              Ketik <strong>{licensePlate}</strong> untuk mengonfirmasi
            </Label>
            <Input
              id="delete-confirm"
              type="text"
              value={confirmText}
              onChange={(event) => setConfirmText(event.target.value)}
              placeholder={licensePlate}
              autoComplete="off"
            />
          </div>

          {error ? <FormError message={error} onRetry={remove} /> : null}

          <AlertDialogFooter>
            <AlertDialogCancel disabled={pending}>Batal</AlertDialogCancel>
            <Button
              type="button"
              variant="destructive"
              onClick={remove}
              disabled={!unlocked || pending}
              className="bg-red-600 text-white hover:bg-red-700"
            >
              {pending ? (
                <Loader2 className="size-4 animate-spin" />
              ) : (
                <Trash2 className="size-4" />
              )}
              Hapus Permanen
            </Button>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </section>
  )
}
