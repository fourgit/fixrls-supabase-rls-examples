# Issue Template

Do not paste secrets. Do not include `service_role` keys, secret keys, personal
access tokens, JWTs, `DATABASE_URL` values, or production credentials.

## Problem

Describe the issue using generic placeholders.

## Access Model

Which model is closest?

- User-owned rows.
- Organization-owned rows.
- Public-read and private-write rows.
- Other placeholder model.

## Operation

Which operation is failing or unclear?

- SELECT
- INSERT
- UPDATE
- DELETE
- Key placement
- MCP setup

## Placeholder Schema

Paste generic table and column names only.

```sql
-- Example placeholder shape:
-- public.example_table(id uuid, user_id uuid, created_at timestamptz)
```

## Expected Behavior

Describe who should be able to read, create, update, or delete rows.

## Current Policy Shape

Paste placeholder-only policy logic. Remove real identifiers and credentials.
