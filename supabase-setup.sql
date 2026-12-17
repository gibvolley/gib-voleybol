-- GİB Voleybol ortak maç kayıtları
-- Supabase Dashboard > SQL Editor bölümünde bu dosyanın tamamını çalıştırın.

create table if not exists public.gib_matches (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.gib_match_stats (
  match_id text primary key references public.gib_matches(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.gib_matches enable row level security;
alter table public.gib_match_stats enable row level security;

revoke all on table public.gib_matches from anon, authenticated;
revoke all on table public.gib_match_stats from anon, authenticated;

grant select, insert, update, delete on table public.gib_matches to authenticated;
grant select, insert, update, delete on table public.gib_match_stats to authenticated;

drop policy if exists "Team members can manage matches" on public.gib_matches;
create policy "Team members can manage matches"
on public.gib_matches for all to authenticated
using (true) with check (true);

drop policy if exists "Team members can manage match stats" on public.gib_match_stats;
create policy "Team members can manage match stats"
on public.gib_match_stats for all to authenticated
using (true) with check (true);
