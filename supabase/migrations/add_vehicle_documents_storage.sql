-- Private Storage bucket for vehicle document dates (JSON per vehicle).
-- The app reads/writes it server-side with the service role key.
insert into storage.buckets (id, name, public)
values ('documents', 'documents', false)
on conflict (id) do update set public = false;
