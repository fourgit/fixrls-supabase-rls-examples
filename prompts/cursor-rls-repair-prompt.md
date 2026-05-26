# Cursor RLS Repair Prompt

Use this prompt with placeholder schema and policy definitions. Do not paste real
secrets, production credentials, JWTs, database URLs, or access tokens.

```text
You are helping repair Supabase RLS policies from placeholder schema and policy
definitions that I provide. Do not ask for or expose secrets. Do not connect
directly to Supabase. Do not request service_role keys, secret keys, personal
access tokens, JWTs, DATABASE_URL values, or production credentials.

Inspect the table definitions, owner columns, organization membership tables,
and existing policy definitions below. Generate placeholder-only RLS SQL that I
can review and adapt in a non-production project.

Please include:
- The likely cause of the RLS failure.
- Separate SELECT, INSERT, UPDATE, and DELETE policy suggestions when relevant.
- A practical explanation of USING vs WITH CHECK.
- A two-user proof-of-fix test plan.
- Notes that flag any service_role or secret-key usage in browser/client code.
- Warnings where key rotation or removal is required before policy repair.

Relevant FixRLS page:
https://fixrls.dev/new-row-violates-row-level-security-policy

Placeholder schema and policies:
[paste placeholder-only schema and policy definitions here]
```
