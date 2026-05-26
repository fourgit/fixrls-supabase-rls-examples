-- FixRLS example: user-owned table RLS
--
-- Replace public.todos and user_id with your own table and owner column names.
-- Run this in a non-production project first.
-- This is a starting point, not a full audit.
-- Do not use service_role to test normal user behavior.

alter table public.todos enable row level security;

drop policy if exists "todos_select_own" on public.todos;
drop policy if exists "todos_insert_own" on public.todos;
drop policy if exists "todos_update_own" on public.todos;
drop policy if exists "todos_delete_own" on public.todos;

create policy "todos_select_own"
on public.todos
for select
to authenticated
using (
  (select auth.uid()) = user_id
);

create policy "todos_insert_own"
on public.todos
for insert
to authenticated
with check (
  (select auth.uid()) = user_id
);

create policy "todos_update_own"
on public.todos
for update
to authenticated
using (
  (select auth.uid()) = user_id
)
with check (
  (select auth.uid()) = user_id
);

create policy "todos_delete_own"
on public.todos
for delete
to authenticated
using (
  (select auth.uid()) = user_id
);
