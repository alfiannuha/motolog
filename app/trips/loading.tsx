import { Skeleton } from '@/components/ui/skeleton'

export default function TripsLoading() {
  return (
    <main className="mx-auto w-full max-w-3xl flex-1 px-4 pt-6 pb-28">
      <Skeleton className="mb-4 h-5 w-20" />
      <Skeleton className="mb-2 h-7 w-44" />
      <Skeleton className="mb-6 h-5 w-72" />
      <Skeleton className="mb-8 h-56 w-full rounded-2xl" />
      <Skeleton className="mb-3 h-5 w-28" />
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
        <Skeleton className="h-72 rounded-2xl" />
        <Skeleton className="h-72 rounded-2xl" />
      </div>
    </main>
  )
}
