# New Row Violates Row-Level Security Policy

The common cause of this insert error is that RLS is enabled, but the row being
inserted does not satisfy an `INSERT` policy's `WITH CHECK` condition. A table
can have a valid `SELECT` policy and still reject inserts.

Use FixRLS:
[Fix a new row violates row-level security policy error](https://fixrls.dev/new-row-violates-row-level-security-policy)

## USING vs WITH CHECK

`USING` controls which existing rows a user can see, update, or delete.

`WITH CHECK` controls which new row values a user is allowed to insert or save
during an update.

For a user-owned table, the usual repair starting point is:

```sql
-- See examples/user-owned-table-rls.sql for the full placeholder template.
create policy "todos_insert_own"
on public.todos
for insert
to authenticated
with check (
  (select auth.uid()) = user_id
);
```

Replace `public.todos` and `user_id` with your own table and owner column names.
Validate in a non-production project before applying broadly.

## Insert Error Checklist

- RLS is enabled on the table.
- A policy exists for `INSERT`.
- The `WITH CHECK` condition matches the row being inserted.
- `(select auth.uid())` matches the row's owner column.
- The request is authenticated.
- You are not testing normal user behavior with `service_role`.

This checklist is a repair starting point, not a complete security review.
