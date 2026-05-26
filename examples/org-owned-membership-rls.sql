-- FixRLS example: organization-owned membership RLS
--
-- Replace public.projects, public.organization_members, organization_id,
-- user_id, and role names with your own schema.
-- Run this in a non-production project first.
-- This is a starting point, not a full audit.
-- Do not use service_role to test normal user behavior.

alter table public.projects enable row level security;

drop policy if exists "projects_select_member" on public.projects;
drop policy if exists "projects_insert_member" on public.projects;
drop policy if exists "projects_update_member" on public.projects;
drop policy if exists "projects_delete_member" on public.projects;

create policy "projects_select_member"
on public.projects
for select
to authenticated
using (
  exists (
    select 1
    from public.organization_members m
    where m.organization_id = projects.organization_id
      and m.user_id = (select auth.uid())
  )
);

create policy "projects_insert_member"
on public.projects
for insert
to authenticated
with check (
  exists (
    select 1
    from public.organization_members m
    where m.organization_id = projects.organization_id
      and m.user_id = (select auth.uid())
  )
);

create policy "projects_update_member"
on public.projects
for update
to authenticated
using (
  exists (
    select 1
    from public.organization_members m
    where m.organization_id = projects.organization_id
      and m.user_id = (select auth.uid())
  )
)
with check (
  exists (
    select 1
    from public.organization_members m
    where m.organization_id = projects.organization_id
      and m.user_id = (select auth.uid())
  )
);

create policy "projects_delete_member"
on public.projects
for delete
to authenticated
using (
  exists (
    select 1
    from public.organization_members m
    where m.organization_id = projects.organization_id
      and m.user_id = (select auth.uid())
  )
);

-- If your access model has roles, add role checks to the EXISTS query.
-- For example:
--   and m.role in ('owner', 'admin', 'member')
--
-- For destructive actions, you may want a narrower role list such as:
--   and m.role in ('owner', 'admin')
