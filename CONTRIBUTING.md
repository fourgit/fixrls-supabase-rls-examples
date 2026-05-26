# Contributing

Thanks for helping improve these FixRLS companion examples.

Contribution rules:

- Use placeholder-only examples.
- Do not include real credentials, keys, tokens, JWTs, project identifiers, or
  database URLs.
- Do not make official Supabase affiliation claims.
- Do not use wording such as "secure", "audit passed", or other absolute
  verification claims.
- Keep examples small and understandable.
- Prefer repair starting points over broad scanner language.
- Include non-production validation wording when a change includes SQL or test
  guidance.

Good contributions usually include:

- A minimal schema shape.
- A clear access model.
- Separate `USING` and `WITH CHECK` reasoning when relevant.
- A two-user proof-of-fix test path.
- Notes about key placement or MCP guardrails when the example touches client
  access.

Before submitting, run:

```sh
git diff --check
```

Also review your changes for accidental credentials or production-specific
details.
