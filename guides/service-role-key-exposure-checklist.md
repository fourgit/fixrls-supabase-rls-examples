# Service Role Key Exposure Checklist

`service_role` and other secret keys are privileged. They should not appear in
browser JavaScript, mobile apps, public repositories, `NEXT_PUBLIC_*`
environment variables, or committed MCP configuration.

Use FixRLS:
[Review service_role key exposure][service-role-key]

## Emergency Checklist

1. Remove the key from client and public code.
2. Rotate or delete the exposed key in Supabase.
3. Move privileged operations to a server route or Supabase Edge Function.
4. Use a publishable or anon key plus RLS for frontend access.
5. Review logs for unusual reads, writes, exports, or schema changes.
6. Add CI checks for forbidden environment variable names and public key leaks.
7. Then adapt normal-client RLS policies for the frontend access model.

Do not assume that adding RLS after exposure proves whether compromise happened.
This repository cannot verify compromise, inspect logs, or validate your live
project.

## Common Placement Mistakes

- `service_role` in browser bundles.
- `service_role` in mobile application code.
- Secret keys stored with `NEXT_PUBLIC_*` names.
- Secret keys committed to public or private repositories.
- Privileged keys placed in MCP configuration that is committed or shared.

Treat exposed privileged credentials as a rotation problem first, then repair
normal-client RLS policies after the secret is removed.

[service-role-key]: https://fixrls.dev/supabase-service-role-key
