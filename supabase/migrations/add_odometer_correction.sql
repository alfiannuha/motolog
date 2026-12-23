-- Odometer corrections (typo / swapped speedometer) keep the required reason.
alter table public.vehicles
  add column if not exists odometer_correction_reason text,
  add column if not exists odometer_correction_at timestamptz;
