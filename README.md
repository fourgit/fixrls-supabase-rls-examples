# FixRLS Supabase RLS Examples

Unofficial Supabase RLS policy examples, key placement checklists, MCP guardrails, and AI repair prompts from FixRLS.

Independent resource. Not affiliated with Supabase. Not a scanner. Do not paste real secrets.

This repository is for developers using Supabase, Lovable, Cursor, Bolt,
Claude Code, or Next.js who need a repair starting point for RLS, key
placement, or Supabase MCP setup issues.

The examples here are intentionally small and placeholder-only. Adapt them to
your schema, validate them in a non-production project, and review the final
policy model before applying it broadly.

## What Is Included

- User-owned RLS templates.
- Organization-owned membership RLS templates.
- Public-read and authenticated-write templates.
- `service_role` exposure checklist.
- Anon and publishable key placement notes.
- Supabase MCP guardrails.
- AI repair prompts for common agent workflows.
- Two-user proof-of-fix test guidance.

## Use FixRLS

For generated copy-paste repair material, use
[FixRLS - Supabase Key & RLS Fix Kit](https://fixrls.dev/).

Core Fix Kit pages:

- [Fix a new row violates row-level security policy error](https://fixrls.dev/new-row-violates-row-level-security-policy)
- [Review service_role key exposure][service-role-key]
- [Check publishable key frontend usage](https://fixrls.dev/supabase-publishable-key)
- [Review exposed anon key risk](https://fixrls.dev/supabase-anon-key-exposed)
- [Review Supabase MCP setup guardrails](https://fixrls.dev/supabase-mcp-safe-setup)

## Safety Boundaries

- Examples use placeholders only.
- Do not paste real keys, tokens, JWTs, database URLs, or production
  credentials into issues, prompts, commits, or AI tools.
- Do not run examples directly in production.
- Use a non-production Supabase project first.
- `service_role` or secret exposure must be handled by key removal and
  rotation, not only by adding RLS.
- Proof-of-fix testing is not proof of complete security.
- This repository does not connect to Supabase, scan URLs, inspect a live
  database, or verify an application.

## Repository Map

Root:

- [README.md](README.md)
- [LICENSE](LICENSE)
- [SECURITY.md](SECURITY.md)
- [CONTRIBUTING.md](CONTRIBUTING.md)
- [.gitignore](.gitignore)
- [.editorconfig](.editorconfig)

SQL examples:

- [examples/user-owned-table-rls.sql](examples/user-owned-table-rls.sql)
- [examples/org-owned-membership-rls.sql](examples/org-owned-membership-rls.sql)
- [examples/public-read-authenticated-write-rls.sql](examples/public-read-authenticated-write-rls.sql)

Guides:

- [guides/new-row-violates-row-level-security-policy.md](guides/new-row-violates-row-level-security-policy.md)
- [guides/service-role-key-exposure-checklist.md](guides/service-role-key-exposure-checklist.md)
- [guides/publishable-key-frontend-placement.md](guides/publishable-key-frontend-placement.md)
- [guides/anon-key-exposed-safe-or-dangerous.md](guides/anon-key-exposed-safe-or-dangerous.md)
- [guides/supabase-mcp-safe-setup.md](guides/supabase-mcp-safe-setup.md)

AI prompts:

- [prompts/cursor-rls-repair-prompt.md](prompts/cursor-rls-repair-prompt.md)
- [prompts/claude-code-rls-repair-prompt.md](prompts/claude-code-rls-repair-prompt.md)
- [prompts/lovable-bolt-rls-repair-prompt.md](prompts/lovable-bolt-rls-repair-prompt.md)

Tests and checklists:

- [tests/proof-of-fix-two-user-test.md](tests/proof-of-fix-two-user-test.md)
- [checklists/launch-safety-pack-preview.md](checklists/launch-safety-pack-preview.md)

GitHub templates:

- [.github/PULL_REQUEST_TEMPLATE.md](.github/PULL_REQUEST_TEMPLATE.md)
- [.github/ISSUE_TEMPLATE.md](.github/ISSUE_TEMPLATE.md)

## Contributing

Contributions are welcome when they keep the repository safe and practical.

Before opening an issue or pull request:

- Use placeholder table, column, project, and role names.
- Do not include real credentials or production identifiers.
- Do not claim official Supabase affiliation.
- Do not describe this repository as a scanner or audit platform.
- Include wording that tells readers to validate in a non-production project.
- Prefer focused repair starting points over broad platform language.

See [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md).

## License

MIT. See [LICENSE](LICENSE).

[service-role-key]: https://fixrls.dev/supabase-service-role-key
