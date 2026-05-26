# Publishable Key Frontend Placement

Frontend public key usage still requires strict RLS and clear authentication
boundaries. A public key in the browser is not a substitute for ownership,
membership, or storage policies.

Use FixRLS:
[Check publishable key frontend usage](https://fixrls.dev/supabase-publishable-key)

## Frontend Placement Checklist

- No `service_role` key is present in frontend code.
- RLS is enabled on exposed tables.
- A user ownership policy exists for private user-owned rows.
- An organization membership policy exists when rows belong to teams or
  workspaces.
- Storage bucket policies are reviewed if Supabase Storage is used.
- Access is tested with two different users.

## Practical Review Notes

For user-owned data, check that inserts and updates use `WITH CHECK`, not only
`USING`.

For organization-owned data, confirm that membership checks reference the row's
organization identifier and the current authenticated user.

For public-read content, separate public read behavior from authenticated write
behavior. Published rows can often be public while draft rows remain private.

Validate in a non-production project before applying changes broadly.
