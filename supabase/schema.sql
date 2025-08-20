create extension if not exists "pgcrypto";

create sequence if not exists offers_internal_id_seq start 1;

create table if not exists public.offers (
  id uuid primary key default gen_random_uuid(),
  internal_id int default nextval('offers_internal_id_seq'),
  date date,
  vertical text,
  provider_type text,
  stake numeric,
  cheki numeric,
  insurance boolean default false,
  rolling_reserve boolean default false,
  settlement text
);

alter table public.offers enable row level security;

-- permissive policies for public anon
create policy if not exists offers_select_all on public.offers for select using (true);
create policy if not exists offers_insert_all on public.offers for insert with check (true);
create policy if not exists offers_update_all on public.offers for update using (true) with check (true);
create policy if not exists offers_delete_all on public.offers for delete using (true);
