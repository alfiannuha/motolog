import * as React from 'react'

import { cn } from '@/lib/utils'

export function NumberInput({
  className,
  inputMode = 'numeric',
  ...props
}: React.ComponentProps<'input'>) {
  return (
    <input
      inputMode={inputMode}
      autoComplete="off"
      className={cn('field tabular-nums', className)}
      {...props}
    />
  )
}
