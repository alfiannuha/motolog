-- Base schema reconstructed from types/database.ts so a fresh Supabase
-- database can be created from this repository. Later migrations add
-- transmission_type, tax/plate dates, odometer correction, trips, fuel,
-- specs/workshops, complaints, tires/batteries, push and storage buckets.

create extension if not exists pgcrypto;

create table if not exists public.vehicles (
  id uuid primary key default gen_random_uuid(),
  name varchar(100) not null,
  license_plate varchar(20) not null,
  vehicle_type varchar(20) not null default 'motorcycle'
    check (vehicle_type in ('motorcycle', 'car')),
  manufacture_year integer,
  current_odometer integer not null default 0 check (current_odometer >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.maintenance_rules (
  id uuid primary key default gen_random_uuid(),
  vehicle_id uuid not null references public.vehicles(id) on delete cascade,
  part_name varchar(100) not null,
  interval_km integer,
  interval_months integer,
  last_service_odometer integer not null default 0,
  last_service_date date not null default current_date
);

create table if not exists public.maintenance_logs (
  id uuid primary key default gen_random_uuid(),
  vehicle_id uuid not null references public.vehicles(id) on delete cascade,
  service_date date not null default current_date,
  odometer integer not null,
  workshop_name varchar(150),
  total_cost numeric(12, 2) not null default 0,
  receipt_image_url text,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.maintenance_log_items (
  id uuid primary key default gen_random_uuid(),
  log_id uuid not null references public.maintenance_logs(id) on delete cascade,
  rule_id uuid references public.maintenance_rules(id) on delete set null,
  item_name varchar(100) not null,
  item_type varchar(20) not null default 'part'
    check (item_type in ('part', 'service_fee')),
  cost numeric(12, 2) not null default 0
);

create index if not exists idx_maintenance_rules_vehicle
  on public.maintenance_rules(vehicle_id);
create index if not exists idx_maintenance_logs_vehicle
  on public.maintenance_logs(vehicle_id, service_date desc);
create index if not exists idx_maintenance_log_items_log
  on public.maintenance_log_items(log_id);
create index if not exists idx_maintenance_log_items_rule
  on public.maintenance_log_items(rule_id);
