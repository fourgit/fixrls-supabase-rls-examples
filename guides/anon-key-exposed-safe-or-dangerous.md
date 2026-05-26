# Anon Key Exposed: Acceptable or Dangerous?

Anon keys are expected to be public in many Supabase frontend setups. Exposed
anon access can be acceptable when RLS is enabled and policies match the intended
access model.

Use FixRLS:
[Review exposed anon key risk](https://fixrls.dev/supabase-anon-key-exposed)

## When Public Anon Access Can Be Acceptable

- RLS is enabled on tables reachable from the client.
- Private rows have owner or membership checks.
- Public rows are intentionally public.
- Inserts and updates have `WITH CHECK` conditions.
- Storage buckets have policies that match the app's access model.
- Two-user proof-of-fix tests pass in a non-production project.

## Dangerous Signs

- RLS is disabled.
- Public tables contain private data.
- Policies are broadly permissive, such as `true`.
- Owner checks are missing.
- Organization membership checks are missing.
- Testing was done only as `service_role`.

Avoid treating anon key exposure as automatically good or bad. The key question
is whether your RLS, storage policies, and authentication boundaries match the
data model.
