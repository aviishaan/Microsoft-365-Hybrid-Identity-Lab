# 07 — UPN and Sign-in Considerations

## Observed condition

The Microsoft Entra Connect Sync sign-in configuration page showed:

- Active Directory UPN suffix: `alptech.local`
- Microsoft Entra ID domain: **Not Added**
- The option **Continue without matching all UPN suffixes to verified domains** was selected.

Screenshot: [UPN suffix check](../Screenshots/Entra-Connect/02-upn-suffix-check.jpg).

## Paired UPN test evidence

The latest test screenshots show the same lab user's UPN in both directories:

- AD DS PowerShell result: the user UPN ended with `@alptech.local`.
- Microsoft Entra ID user overview: the corresponding cloud UPN ended with `@tenant.onmicrosoft.com` (tenant and user portions have been replaced with generic values in the public screenshot).

See [UPN test evidence](../Screenshots/Testing/README.md).

**Assessment: Passed for the captured example.** The source UPN suffix was non-routable and the cloud UPN used the tenant's `.onmicrosoft.com` suffix.

## Why this matters

A UPN is the user sign-in name in the form `user@domain`. An internal AD DS suffix such as `.local` is not a public domain that can be verified in Microsoft Entra ID. Microsoft documents that a UPN containing a non-routable suffix such as `.local` is synchronized using the tenant's default `.onmicrosoft.com` domain.

The cloud sign-in name can therefore differ from the original on-premises UPN. The exact transformed value should be verified on the cloud user rather than assumed.

## Recommended lab follow-up

For a cleaner hybrid identity experience:

1. Use a public domain that you own and can verify in the Microsoft Entra tenant.
2. Add that domain as an alternate UPN suffix in AD DS.
3. Update lab users' UPNs to use the verified suffix.
4. Run synchronization.
5. Verify the synchronized UPN value in Microsoft Entra ID.
6. Perform a controlled sign-in test with a non-privileged test account.

Do not use a domain you do not own or cannot verify.

## PHS and UPN are separate settings

Password Hash Synchronization determines how password hash data is synchronized for cloud authentication. The UPN suffix determines the user's sign-in name. Enabling PHS does not verify a domain or preserve an unverified `.local` UPN as the cloud sign-in name.

## Microsoft references

- [Prepare a non-routable domain for directory synchronization](https://learn.microsoft.com/en-us/microsoft-365/identity/prepare-a-non-routable-domain-for-directory-synchronization)
- [Microsoft Entra Connect user sign-in options](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/plan-connect-user-signin)
- [Microsoft Entra Connect: UserPrincipalName population](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/plan-connect-userprincipalname)
