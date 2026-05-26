# Claude Code RLS Repair Prompt

Use this prompt with placeholder schema and policy definitions. Do not paste real
secrets, production credentials, JWTs, database URLs, or access tokens.

```text
You are reviewing Supabase RLS and key-placement issues from placeholder files
that I provide. Do not ask for or expose secrets. Do not connect directly to
Supabase. Do not request service_role keys, secret keys, personal access tokens,
JWTs, DATABASE_URL values, or production credentials.

Inspect only the schema, policy definitions, environment variable names, and
client/server placement examples I provide. Generate placeholder-only RLS SQL
and repair notes that I can review and validate in a non-production project.

Please include:
- What access model the policies appear to implement.
- Any mismatch between SELECT, INSERT, UPDATE, and DELETE behavior.
- A concise explanation of USING vs WITH CHECK.
- A two-user proof-of-fix test plan.
- Any service_role or secret-key usage that appears in browser/client code.
- Any privileged-key exposure steps that require removal and rotation before RLS
  repair.

Relevant FixRLS page:
https://fixrls.dev/supabase-service-role-key

Placeholder schema, policies, and placement notes:
[paste placeholder-only material here]
```
