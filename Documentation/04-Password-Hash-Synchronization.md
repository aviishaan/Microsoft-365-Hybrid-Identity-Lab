# 04 — Password Hash Synchronization

## Configuration evidence

The Microsoft Entra Connect Sync **Ready to configure** screen explicitly lists **Enable password hash synchronization**. The operator also confirmed that PHS was enabled and that users could sign in using their on-premises Active Directory password.

Screenshot: [Ready to configure](../Screenshots/Entra-Connect/03-ready-to-configure.webp).

## What this demonstrates

Password Hash Synchronization allows users to authenticate to Microsoft Entra ID using password hash data derived from their on-premises AD DS password. The password itself is not synchronized as plain text.

## Validation to capture

For a stronger portfolio evidence trail, add a repeatable test record with:

- A dedicated non-privileged lab test account.
- Confirmation that the account is in synchronization scope.
- Confirmation that the synchronized identity appears in Microsoft Entra ID.
- A successful cloud sign-in test for that test account.
- The time and result of the test, with user identifiers masked.

Do not include passwords, password hashes, authentication tokens, or sign-in session artifacts in the repository.

## Evidence classification

- **Wizard setting:** directly visible in the screenshot.
- **Successful password-based sign-in:** confirmed by the lab operator; a corresponding sign-in result screenshot is not yet included.
