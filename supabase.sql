-- Run this once in Supabase: SQL Editor > New query > paste > Run.
create table if not exists public.tracker_docs (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  key text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

alter table public.tracker_docs enable row level security;

-- Each person can only see and change their own rows.
create policy "own rows" on public.tracker_docs
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

create or replace function public.touch_updated_at() returns trigger
language plpgsql as $$ begin new.updated_at = now(); return new; end $$;

create trigger touch before update on public.tracker_docs
  for each row execute function public.touch_updated_at();

create index if not exists tracker_docs_user_updated on public.tracker_docs (user_id, updated_at);
