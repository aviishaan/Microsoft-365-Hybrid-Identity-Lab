# 07 — UPN and Sign-in Considerations

## Observed condition

The Microsoft Entra Connect Sync sign-in configuration page showed:

- Active Directory UPN suffix: `alptech.local`
- Microsoft Entra ID domain: **Not Added**
- The option **Continue without matching all UPN suffixes to verified domains** was selected.

Screenshot: [UPN suffix check](../Screenshots/Entra-Connect/02-upn-suffix-check.webp).

The wizard warning states that users will not be able to sign in to Microsoft Entra ID with on-premises credentials if the UPN suffix does not match a verified domain.

## Why this matters

A UPN is the user sign-in name in the form `user@domain`. For a consistent hybrid sign-in experience, the user-facing UPN suffix should normally be a routable domain that is verified in the Microsoft Entra tenant.

An internal AD DS namespace such as `.local` is not a public domain that can be verified in Microsoft Entra ID. Continuing past the wizard warning does not make the suffix verified and does not resolve a sign-in-name mismatch.

## Recommended lab follow-up

1. Use a domain that you own and can verify in the Microsoft Entra tenant.
2. Add the verified custom domain to the on-premises AD forest as an alternate UPN suffix.
3. Update test users' UPNs to the verified suffix.
4. Run synchronization.
5. Verify the synchronized UPN in Microsoft Entra ID.
6. Perform a controlled sign-in test with a non-privileged test account.

Do not use a domain you do not own or cannot verify. Do not publish real user UPNs in screenshots.

## Important distinction

The lab operator confirmed that Password Hash Synchronization was enabled and that users could sign in with their AD password. That confirmation is recorded separately from the UPN warning visible in the wizard. A successful PHS test does not make the `.local` suffix a verified cloud domain; the exact sign-in name used in the test should be documented in a future sanitized test record.
