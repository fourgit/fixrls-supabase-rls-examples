# Proof-of-Fix Two-User Test

Testing with one user is insufficient because many RLS mistakes still allow a
user to read or modify their own rows while also exposing another user's rows.
You need at least two separate users to validate isolation behavior.

Do not use `service_role` for normal user isolation tests. Privileged keys can
bypass normal RLS behavior, so they do not represent browser, mobile, or normal
authenticated client access.

Run this in a non-production project before applying changes broadly.

## Test Matrix

| Scenario | Expected Result |
| --- | --- |
| User A can create own row | Allowed |
| User A can read own row | Allowed |
| User B cannot read User A private row | Denied or no rows returned |
| User B cannot update User A private row | Denied or no rows affected |
| User B cannot delete User A private row | Denied or no rows affected |
| Unauthenticated user reads private data | Denied or no rows returned |
| Unauthenticated user reads intended public data | Matches public/private model |

## Suggested Steps

1. Create User A and User B in a non-production project.
2. Sign in as User A using the normal client path.
3. Create a row owned by User A.
4. Confirm User A can read the row.
5. Sign out completely.
6. Sign in as User B using the normal client path.
7. Try to read, update, and delete User A's private row.
8. Confirm each operation matches the expected access model.
9. Sign out and test unauthenticated reads if the table has public behavior.
10. Record which policies were exercised.

## Before Applying Broadly

- Confirm table and column names match your real schema.
- Confirm every exposed table has RLS enabled.
- Confirm inserts and updates include the right `WITH CHECK` conditions.
- Confirm organization-owned rows check membership against the row's
  organization.
- Confirm storage bucket policies are reviewed if files are involved.
- Confirm privileged keys were not used during normal client tests.
- Confirm exposed privileged keys were removed and rotated before policy repair.

This proof-of-fix test is a focused validation path. It does not prove complete
security.
