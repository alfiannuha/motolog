import { Skeleton } from '@/components/ui/skeleton'

export default function VehicleLoading() {
  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 pt-6 pb-28">
      <Skeleton className="mb-4 h-5 w-20" />
      <div className="mb-4 rounded-2xl border border-border p-5">
        <div className="flex items-center gap-3">
          <Skeleton className="size-10 rounded-xl" />
          <div className="grid flex-1 gap-2">
            <Skeleton className="h-5 w-40" />
            <Skeleton className="h-4 w-28" />
          </div>
        </div>
        <Skeleton className="mt-4 h-10 w-44" />
        <div className="mt-4 flex gap-2">
          <Skeleton className="h-12 w-28" />
          <Skeleton className="h-12 w-28" />
        </div>
      </div>
      <Skeleton className="mb-6 h-14 w-full rounded-xl" />
      <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
        <Skeleton className="h-32" />
        <Skeleton className="h-32" />
        <Skeleton className="h-32" />
        <Skeleton className="h-32" />
      </div>
    </main>
  )
}
