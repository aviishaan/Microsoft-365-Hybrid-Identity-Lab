# 07 — UPN and Sign-in Considerations

## Observed condition

The Microsoft Entra Connect Sync sign-in configuration page showed:

- Active Directory UPN suffix: `alptech.local`
- Microsoft Entra ID domain: **Not Added**
- The option **Continue without matching all UPN suffixes to verified domains** was selected.

Screenshot: [UPN suffix check](../Screenshots/Entra-Connect/02-upn-suffix-check.jpg).

The wizard warning states that users cannot sign in to Microsoft Entra ID with their on-premises sign-in name when the UPN suffix does not match a verified domain.

## What happens to a non-routable UPN

An internal AD DS suffix such as `.local` cannot be verified as a public Microsoft 365 domain. Microsoft documents that a UPN containing a non-routable suffix such as `.local` is synchronized to the tenant's default `.onmicrosoft.com` domain. For example, a source UPN such as `user@alptech.local` can be represented in Microsoft Entra ID with the tenant's `.onmicrosoft.com` suffix.

This means the cloud sign-in name can differ from the original on-premises UPN. It is not accurate to conclude that the user can never sign in: with Password Hash Synchronization, the password can still be used with the resulting cloud sign-in name. The exact sign-in identifier used in this lab has not yet been recorded.

## Recommended lab follow-up

For a cleaner hybrid identity experience:

1. Use a public domain that you own and can verify in the Microsoft Entra tenant.
2. Add that domain as an alternate UPN suffix in Active Directory Domains and Trusts.
3. Update lab users' UPNs to use the verified suffix.
4. Run synchronization.
5. Verify the synchronized UPN value in Microsoft Entra ID.
6. Perform a controlled sign-in test with a non-privileged test account.

Microsoft's guidance for a non-routable domain describes adding a verified UPN suffix and updating the user accounts. Do not use a domain you do not own or cannot verify.

## PHS and UPN are separate settings

Password Hash Synchronization determines how password hash data is synchronized for cloud authentication. The UPN suffix determines the user's sign-in name. Enabling PHS does not verify a domain or preserve an unverified `.local` UPN as the cloud sign-in name.

The lab operator confirmed that PHS was enabled and that users could sign in using their AD password. A future test record should identify the sanitized cloud sign-in suffix used (for example, the verified custom domain or the tenant's `.onmicrosoft.com` suffix).

## Microsoft references

- [Prepare a non-routable domain for directory synchronization](https://learn.microsoft.com/en-us/microsoft-365/identity/prepare-a-non-routable-domain-for-directory-synchronization)
- [Microsoft Entra Connect user sign-in options](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/plan-connect-user-signin)
- [Microsoft Entra Connect: UserPrincipalName population](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/plan-connect-userprincipalname)
