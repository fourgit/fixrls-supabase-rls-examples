# Security Policy

Do not open issues, pull requests, discussions, or comments with real secrets.

Do not paste:

- `service_role` keys.
- Secret keys.
- Personal access tokens.
- Access tokens.
- `DATABASE_URL` values.
- JWTs.
- Production credentials.

If a secret was exposed, rotate or delete it in the provider dashboard. Removing
the value from a public issue or commit is not enough.

This repository is not a security audit channel. It provides placeholder-only
examples, checklists, prompts, and proof-of-fix guidance that you can adapt and
validate in a non-production project.

For product contact: support@fixrls.dev
