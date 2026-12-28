-- Trip log MotoLog. Route points are stored only after the first and last
-- 200 m are removed by the server (privacy), while distance/speed stats are
-- computed from the full filtered track. Location data is never exposed via
-- public REST: RLS is on and anon/authenticated are revoked, so only the app
-- server (after verifying the single owner's session) can read it.
CREATE TABLE IF NOT EXISTS public.trips (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  vehicle_id UUID NOT NULL REFERENCES public.vehicles(id) ON DELETE CASCADE,
  started_at TIMESTAMPTZ NOT NULL,
  ended_at TIMESTAMPTZ NOT NULL,
  distance_m DOUBLE PRECISION NOT NULL DEFAULT 0,
  duration_s INTEGER NOT NULL DEFAULT 0,
  avg_speed_kmh DOUBLE PRECISION NOT NULL DEFAULT 0,
  max_speed_kmh DOUBLE PRECISION NOT NULL DEFAULT 0,
  route_points JSONB NOT NULL DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS trips_vehicle_started_idx
  ON public.trips (vehicle_id, started_at DESC);
CREATE INDEX IF NOT EXISTS trips_started_idx
  ON public.trips (started_at DESC);

ALTER TABLE public.trips ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.trips FROM anon, authenticated;

-- Estimated odometer: null means use current_odometer (last speedometer entry).
ALTER TABLE public.vehicles
  ADD COLUMN IF NOT EXISTS estimated_odometer DOUBLE PRECISION;
