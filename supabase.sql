-- Run once in Supabase > SQL Editor. One private row per user; RLS blocks everyone else.
create table public.budgets (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.budgets enable row level security;
grant select, insert, update on public.budgets to authenticated;
create policy "read own" on public.budgets for select using (auth.uid() = user_id);
create policy "insert own" on public.budgets for insert with check (auth.uid() = user_id);
create policy "update own" on public.budgets for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
