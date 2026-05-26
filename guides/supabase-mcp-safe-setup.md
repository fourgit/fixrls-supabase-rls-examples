# Supabase MCP Safe Setup

Supabase MCP workflows in Cursor, Claude Code, and similar agent tools can be
useful, but they need clear boundaries. Do not commit credentials or allow an
agent to mutate production data without explicit review.

Use FixRLS:
[Review Supabase MCP setup guardrails](https://fixrls.dev/supabase-mcp-safe-setup)

## Guardrails

- Do not commit access tokens.
- Do not place `service_role` keys in MCP configuration.
- Scope configuration to the intended project reference.
- Use read-only mode where possible.
- Require manual approval for mutations.
- Avoid production data where possible.
- Rotate credentials if they were committed or shared.

## Prompting Agents

Give agents placeholder schema and policy definitions rather than production
credentials. Ask for SQL patches, review notes, and two-user proof-of-fix test
steps that you can review before running.

Do not include real MCP configuration containing tokens in public issues, pull
requests, or AI prompts.
