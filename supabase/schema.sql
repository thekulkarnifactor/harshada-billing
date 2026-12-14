-- Harshada Enterprises billing: run this once in Supabase → SQL Editor → New query → Run.
-- One table holds invoices, customers, items and settings. Each row belongs to the
-- signed-in user, and row-level security lets a user see and change only their own rows.

create table if not exists public.records (
  owner      uuid        not null default auth.uid() references auth.users(id) on delete cascade,
  col        text        not null check (col in ('customers', 'items', 'invoices', 'config')),
  id         text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (owner, col, id)
);

alter table public.records enable row level security;

drop policy if exists "read own records"   on public.records;
drop policy if exists "insert own records" on public.records;
drop policy if exists "update own records" on public.records;
drop policy if exists "delete own records" on public.records;

create policy "read own records"   on public.records for select to authenticated using (owner = (select auth.uid()));
create policy "insert own records" on public.records for insert to authenticated with check (owner = (select auth.uid()));
create policy "update own records" on public.records for update to authenticated using (owner = (select auth.uid())) with check (owner = (select auth.uid()));
create policy "delete own records" on public.records for delete to authenticated using (owner = (select auth.uid()));

revoke all on public.records from anon;
grant select, insert, update, delete on public.records to authenticated;
