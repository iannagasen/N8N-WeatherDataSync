grant all on table public.cities to service_role;
grant all on table public.readings to service_role;
grant all on table public.cities to anon, authenticated;
grant all on table public.readings to anon, authenticated;
grant usage, select on all sequences in schema public to service_role, anon, authenticated;