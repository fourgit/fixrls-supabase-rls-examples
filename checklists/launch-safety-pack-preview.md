# Launch Safety Pack Preview

This checklist previews the kind of review material a FixRLS Launch Safety Pack
can help organize. It is a starting point for non-production validation, not a
scanner or audit result.

Use FixRLS:
[FixRLS - Supabase Key & RLS Fix Kit](https://fixrls.dev/)

FixRLS currently collects early-access intent only; no payment is collected from
this repository.

## Preview Checklist

- All-table RLS policy review.
- Anon and publishable key placement review.
- `service_role` exposure review.
- Supabase MCP configuration review.
- Storage bucket policy review.
- Two-user proof-of-fix tests.
- AI repair prompts for RLS SQL and key-placement notes.

## What To Prepare

- Placeholder schema names and column names.
- The intended access model for each table.
- Whether rows are user-owned, organization-owned, or public-read.
- Existing policy names and logic, with secrets removed.
- Frontend key placement notes, with real values removed.
- MCP configuration shape, with tokens removed.

Validate generated SQL and test guidance in a non-production project before
applying broadly.
