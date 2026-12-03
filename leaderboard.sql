-- Daily Color Challenge leaderboard.
-- Paste this whole file into Supabase: SQL Editor > New query > Run.

create table public.scores (
  id         bigint generated always as identity primary key,
  day        int  not null,                       -- puzzle number (1 = 2026-12-01)
  name       text not null check (char_length(btrim(name)) between 1 and 20),
  score      int  not null check (score between 0 and 10000),
  squares    text not null check (char_length(squares) <= 10),
  device     uuid not null,                       -- random id kept in the player's browser
  created_at timestamptz not null default now(),
  unique (day, device)                            -- one posted score per device per puzzle
);

create index scores_day_rank on public.scores (day, score desc, created_at);

alter table public.scores enable row level security;

-- Anyone can read the board.
create policy "Anyone can read scores"
  on public.scores for select
  to anon, authenticated
  using (true);

-- Anyone can post, but only for today's puzzle (one day of slack covers time zones).
create policy "Post scores for today's puzzle"
  on public.scores for insert
  to anon, authenticated
  with check (
    day between (current_date - date '2026-11-30') - 1
            and (current_date - date '2026-11-30') + 1
  );

-- Nobody can edit or delete through the public key. Device ids stay hidden.
revoke all on public.scores from anon, authenticated;
grant select (id, day, name, score, squares, created_at) on public.scores to anon, authenticated;
grant insert (day, name, score, squares, device) on public.scores to anon, authenticated;
