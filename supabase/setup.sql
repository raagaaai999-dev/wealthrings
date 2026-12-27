-- Run once in Supabase: SQL Editor > New query > paste > Run.
-- Creates one private row of balances per signed-in user.

create table public.wealth_data (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null check (octet_length(data::text) < 500000),
  updated_at timestamptz not null default now()
);

alter table public.wealth_data enable row level security;

revoke all on public.wealth_data from anon, authenticated;
grant select, insert, update on public.wealth_data to authenticated;

create policy "Read own data" on public.wealth_data
  for select to authenticated using ((select auth.uid()) = user_id);

create policy "Add own data" on public.wealth_data
  for insert to authenticated with check ((select auth.uid()) = user_id);

create policy "Change own data" on public.wealth_data
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
