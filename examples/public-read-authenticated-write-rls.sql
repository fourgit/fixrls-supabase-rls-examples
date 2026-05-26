-- FixRLS example: public-read and authenticated-write RLS
--
-- Replace public.posts, user_id, and published with your own table and column
-- names. This model allows public reads for published rows while restricting
-- draft reads and writes to the authenticated owner.
-- Run this in a non-production project first.
-- This is a starting point, not a full audit.
-- Do not use service_role to test normal user behavior.

alter table public.posts enable row level security;

drop policy if exists "posts_select_published" on public.posts;
drop policy if exists "posts_select_own_drafts" on public.posts;
drop policy if exists "posts_insert_own" on public.posts;
drop policy if exists "posts_update_own" on public.posts;
drop policy if exists "posts_delete_own" on public.posts;

create policy "posts_select_published"
on public.posts
for select
to anon, authenticated
using (
  published = true
);

create policy "posts_select_own_drafts"
on public.posts
for select
to authenticated
using (
  (select auth.uid()) = user_id
);

create policy "posts_insert_own"
on public.posts
for insert
to authenticated
with check (
  (select auth.uid()) = user_id
);

create policy "posts_update_own"
on public.posts
for update
to authenticated
using (
  (select auth.uid()) = user_id
)
with check (
  (select auth.uid()) = user_id
);

create policy "posts_delete_own"
on public.posts
for delete
to authenticated
using (
  (select auth.uid()) = user_id
);
