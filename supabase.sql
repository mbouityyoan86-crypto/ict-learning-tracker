-- À exécuter une seule fois dans Supabase > SQL Editor.
create table if not exists public.ict_tracker_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"videos":[],"concepts":[],"exercises":[],"notes":""}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.ict_tracker_data enable row level security;
drop policy if exists "Users can read their own ICT tracker" on public.ict_tracker_data;
create policy "Users can read their own ICT tracker"
on public.ict_tracker_data for select to authenticated
using (auth.uid() = user_id);
drop policy if exists "Users can insert their own ICT tracker" on public.ict_tracker_data;
create policy "Users can insert their own ICT tracker"
on public.ict_tracker_data for insert to authenticated
with check (auth.uid() = user_id);
drop policy if exists "Users can update their own ICT tracker" on public.ict_tracker_data;
create policy "Users can update their own ICT tracker"
on public.ict_tracker_data for update to authenticated
using (auth.uid() = user_id) with check (auth.uid() = user_id);
