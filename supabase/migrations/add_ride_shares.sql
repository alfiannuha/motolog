-- Shareable ride routes. Each row is a snapshot of a completed trip so
-- revoking or editing the trip never leaks live GPS data. Public links are
-- resolved only by the app server using the unguessable token; RLS is on and
-- anon/authenticated have no direct table access.
CREATE TABLE IF NOT EXISTS public.ride_shares (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  trip_id UUID NOT NULL REFERENCES public.trips(id) ON DELETE CASCADE,
  token TEXT NOT NULL UNIQUE,
  title VARCHAR(150) NOT NULL,
  is_public BOOLEAN NOT NULL DEFAULT false,
  hide_endpoints BOOLEAN NOT NULL DEFAULT true,
  expires_at TIMESTAMPTZ,
  revoked_at TIMESTAMPTZ,
  route_points JSONB NOT NULL DEFAULT '[]'::jsonb,
  distance_m DOUBLE PRECISION NOT NULL DEFAULT 0,
  duration_s INTEGER NOT NULL DEFAULT 0,
  avg_speed_kmh DOUBLE PRECISION NOT NULL DEFAULT 0,
  max_speed_kmh DOUBLE PRECISION NOT NULL DEFAULT 0,
  started_at TIMESTAMPTZ NOT NULL,
  ended_at TIMESTAMPTZ NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS ride_shares_trip_idx
  ON public.ride_shares (trip_id, created_at DESC);
CREATE UNIQUE INDEX IF NOT EXISTS ride_shares_token_idx
  ON public.ride_shares (token);

ALTER TABLE public.ride_shares ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.ride_shares FROM anon, authenticated;
