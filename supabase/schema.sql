-- Pitch jury scoring: run once in the Supabase project the page points to.
create table public.pitch_startups (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 60),
  sort_order bigint not null default (extract(epoch from clock_timestamp()) * 1000)::bigint,
  created_at timestamptz not null default now()
);

create table public.pitch_scores (
  startup_id uuid not null references public.pitch_startups(id) on delete cascade,
  juror smallint not null check (juror between 1 and 3),
  scores jsonb not null default '{}'::jsonb check (jsonb_typeof(scores) = 'object' and pg_column_size(scores) < 2000),
  updated_at timestamptz not null default now(),
  primary key (startup_id, juror)
);

alter table public.pitch_startups enable row level security;
alter table public.pitch_scores enable row level security;

grant select, insert, update, delete on public.pitch_startups to anon, authenticated;
grant select, insert, update, delete on public.pitch_scores to anon, authenticated;

-- Open access: anyone with the page link can read and write these two tables.
create policy "pitch_startups open read" on public.pitch_startups for select to anon, authenticated using (true);
create policy "pitch_startups open insert" on public.pitch_startups for insert to anon, authenticated with check (true);
create policy "pitch_startups open delete" on public.pitch_startups for delete to anon, authenticated using (true);

create policy "pitch_scores open read" on public.pitch_scores for select to anon, authenticated using (true);
create policy "pitch_scores open insert" on public.pitch_scores for insert to anon, authenticated with check (true);
create policy "pitch_scores open update" on public.pitch_scores for update to anon, authenticated using (true) with check (true);

alter publication supabase_realtime add table public.pitch_startups, public.pitch_scores;
