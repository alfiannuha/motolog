export type HistoryTypeFilter = 'all' | 'part' | 'service_fee'

export interface HistoryLogLike {
  service_date: string
  maintenance_log_items: { item_type: string }[]
}

export function historyYears<T extends HistoryLogLike>(logs: T[]): number[] {
  const years = new Set<number>()
  for (const log of logs) {
    const year = Number(log.service_date.slice(0, 4))
    if (Number.isInteger(year)) years.add(year)
  }
  return [...years].sort((a, b) => b - a)
}

export function filterHistory<T extends HistoryLogLike>(
  logs: T[],
  options: { type: HistoryTypeFilter; year: number | 'all' },
): T[] {
  return logs.filter((log) => {
    if (options.year !== 'all' && !log.service_date.startsWith(`${options.year}-`)) {
      return false
    }
    if (
      options.type !== 'all' &&
      !log.maintenance_log_items.some((item) => item.item_type === options.type)
    ) {
      return false
    }
    return true
  })
}

export const HISTORY_PAGE_SIZE = 20

export function paginateHistory<T>(
  items: T[],
  limit: number,
): { visible: T[]; remaining: number } {
  if (limit <= 0) return { visible: [], remaining: items.length }
  return {
    visible: items.slice(0, limit),
    remaining: Math.max(0, items.length - limit),
  }
}
