-- Mes heures : tables + sécurité. À coller dans Supabase > SQL Editor, puis « Run ».

create table if not exists public.heures_entries (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  kind text not null check (kind in ('day', 'rec')),
  data jsonb not null,
  created_at timestamptz not null default now(),
  primary key (user_id, id)
);

create table if not exists public.heures_settings (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

-- Chacun ne voit et ne modifie que ses propres lignes.
alter table public.heures_entries enable row level security;
alter table public.heures_settings enable row level security;

drop policy if exists "entries_own" on public.heures_entries;
create policy "entries_own" on public.heures_entries
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "settings_own" on public.heures_settings;
create policy "settings_own" on public.heures_settings
  for all to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));
