# 04 — Password Hash Synchronization

## Configuration evidence

The Microsoft Entra Connect Sync **Ready to configure** screen explicitly lists **Enable password hash synchronization**. The operator also confirmed that PHS was enabled and that users could sign in using their on-premises Active Directory password.

Screenshot: [Ready to configure](../Screenshots/Entra-Connect/03-ready-to-configure.jpg).

## What this demonstrates

Password Hash Synchronization synchronizes password hash data from on-premises Active Directory to Microsoft Entra ID. Users can use the same password for on-premises and cloud resources without deploying separate authentication infrastructure for cloud sign-in. Passwords are not sent to Microsoft Entra ID or stored there in clear text.

PHS and the user's sign-in identifier are separate concerns. If the on-premises UPN suffix is non-routable or unverified, the cloud UPN may be changed to the tenant's default `.onmicrosoft.com` suffix. See [07 — UPN and Sign-in Considerations](07-UPN-and-Sign-in-Considerations.md).

## Validation to capture

For a stronger portfolio evidence trail, add a repeatable test record with:

- A dedicated non-privileged lab test account.
- Confirmation that the account is in synchronization scope.
- Confirmation that the synchronized identity appears in Microsoft Entra ID.
- A successful cloud sign-in test for that test account.
- The cloud sign-in identifier suffix used in the test.
- The time and result of the test, with user identifiers masked.

Do not include passwords, password hashes, authentication tokens, or sign-in session artifacts in the repository.

## Evidence classification

- **Wizard setting:** directly visible in the screenshot.
- **Successful password-based sign-in:** confirmed by the lab operator; a corresponding sign-in result screenshot and the exact sign-in identifier are not yet included.

## Microsoft reference

- [Microsoft Entra Connect user sign-in options — Password hash synchronization](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/plan-connect-user-signin)
