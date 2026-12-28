import { Skeleton } from '@/components/ui/skeleton'

export default function TripDetailLoading() {
  return (
    <main className="mx-auto flex min-h-dvh w-full max-w-xl flex-col">
      <Skeleton className="min-h-[52dvh] w-full flex-1 rounded-none" />
      <div className="relative -mt-6 rounded-t-3xl bg-card p-5">
        <Skeleton className="mb-3 h-7 w-40" />
        <Skeleton className="mb-5 h-5 w-48" />
        <div className="mb-5 grid grid-cols-3 gap-2">
          <Skeleton className="h-16 rounded-2xl" />
          <Skeleton className="h-16 rounded-2xl" />
          <Skeleton className="h-16 rounded-2xl" />
        </div>
        <div className="flex gap-2">
          <Skeleton className="h-12 w-32 rounded-xl" />
          <Skeleton className="h-12 w-32 rounded-xl" />
        </div>
      </div>
    </main>
  )
}
