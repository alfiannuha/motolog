-- Lock down public REST/storage access. The app server talks to Supabase only
-- through the service_role key after verifying the single allowed user session.
-- No row data is deleted or modified here.

DO $$
DECLARE
  t text;
  tables text[] := ARRAY[
    'vehicles',
    'maintenance_rules',
    'maintenance_logs',
    'maintenance_log_items',
    'fuel_logs',
    'tire_logs',
    'battery_logs',
    'vehicle_specs',
    'trusted_workshops',
    'vehicle_complaints',
    'push_subscriptions'
  ];
  p record;
BEGIN
  FOREACH t IN ARRAY tables LOOP
    IF to_regclass('public.' || t) IS NOT NULL THEN
      EXECUTE format('ALTER TABLE public.%I ENABLE ROW LEVEL SECURITY', t);
      EXECUTE format('REVOKE ALL ON TABLE public.%I FROM anon, authenticated', t);
    END IF;
  END LOOP;

  FOR p IN
    SELECT schemaname, tablename, policyname
    FROM pg_policies
    WHERE schemaname = 'public' AND tablename = ANY (tables)
  LOOP
    EXECUTE format('DROP POLICY %I ON %I.%I', p.policyname, p.schemaname, p.tablename);
  END LOOP;
END $$;

UPDATE storage.buckets SET public = false WHERE id = 'receipts';
