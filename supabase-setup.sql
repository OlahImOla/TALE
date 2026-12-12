-- Run in Supabase: SQL Editor. Then Authentication > Providers > Email: turn OFF "Confirm email".
create table if not exists stories (
  id text primary key,
  title text not null,
  author text,
  cover text,
  chapters jsonb not null default '[]',
  tags jsonb not null default '[]',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);
alter table stories enable row level security;
create policy "anyone can read" on stories for select using (true);
create policy "only OlahImOla writes" on stories for all
  using (auth.jwt()->>'email' = 'olahimola@gmail.com')
  with check (auth.jwt()->>'email' = 'olahimola@gmail.com');

-- Already ran an older version of this file? Run just this line:
alter table stories add column if not exists tags jsonb not null default '[]';

-- GAMES section (light novels / story games)
create table if not exists games (
  id text primary key,
  title text not null,
  author text,
  description text,
  cover text,
  logo text,
  tags jsonb not null default '[]',
  link text,
  html text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);
alter table games enable row level security;
grant select on games to anon, authenticated;
grant insert, update, delete on games to authenticated;
create policy "anyone can read games" on games for select using (true);
create policy "only OlahImOla writes games" on games for all
  using (auth.jwt()->>'email' = 'olahimola@gmail.com')
  with check (auth.jwt()->>'email' = 'olahimola@gmail.com');
