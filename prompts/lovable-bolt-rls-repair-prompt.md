# Lovable and Bolt RLS Repair Prompt

Use this prompt with placeholder schema and policy definitions. Do not paste real
secrets, production credentials, JWTs, database URLs, or access tokens.

```text
You are helping repair a Supabase app generated or edited with Lovable, Bolt, or
a similar AI app builder. Do not ask for or expose secrets. Do not connect
directly to Supabase. Do not request service_role keys, secret keys, personal
access tokens, JWTs, DATABASE_URL values, or production credentials.

Inspect the placeholder schema, policies, and frontend key placement notes that
I provide. Generate placeholder-only SQL and practical repair instructions.

Please include:
- Whether this looks like a user-owned, organization-owned, or public-read and
  authenticated-write access model.
- RLS SQL using placeholders for table and column names.
- A plain-English explanation of USING vs WITH CHECK.
- A two-user proof-of-fix test plan.
- A warning if service_role or secret-key usage appears in browser/client code.
- A note to validate in a non-production project before applying broadly.

Relevant FixRLS page:
https://fixrls.dev/supabase-anon-key-exposed

Placeholder schema, policies, and frontend placement notes:
[paste placeholder-only material here]
```
