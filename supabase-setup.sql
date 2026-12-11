-- Run in Supabase: SQL Editor. Then Authentication > Providers > Email: turn OFF "Confirm email".
create table if not exists stories (
  id text primary key,
  title text not null,
  author text,
  cover text,
  chapters jsonb not null default '[]',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);
alter table stories enable row level security;
create policy "anyone can read" on stories for select using (true);
create policy "only OlahImOla writes" on stories for all
  using (auth.jwt()->>'email' = 'olahimola@tale-library.app')
  with check (auth.jwt()->>'email' = 'olahimola@tale-library.app');
