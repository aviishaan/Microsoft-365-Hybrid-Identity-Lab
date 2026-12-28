# Test Execution Evidence

The redacted test screenshots have been uploaded into the five folders below. Each folder contains its own evidence index and direct image links.

| Folder | Test area | Evidence |
|---|---|---|
| [UPN](UPN/) | UPN mapping | AD DS source UPN and Entra ID cloud UPN |
| [PHS](PHS/) | Password Hash Synchronization | AD password reset dialog, cloud password-entry page, and redacted Authenticator enrollment stage |
| [User Provisioning](User-Provisioning/) | User creation | AD user creation summary and corresponding cloud user list |
| [Group Provisioning](Group-Provisioning/) | Group creation and source | AD group creation, Entra ID group list, and AD-sourced group evidence |
| [Delta Sync](Delta-Sync/) | Attribute synchronization and connector operations | AD-side Department change and synchronization run history |

## Important security rules

- Never upload passwords, password hashes, access tokens, recovery codes, or live authentication secrets.
- The Authenticator QR code and manual setup key must be fully covered in any public screenshot.
- Mask personal names, UPNs, email addresses, tenant identifiers, Object IDs, service-account identifiers, distinguished names, and internal server endpoints where they are not needed to explain the test.
- Keep actual operation statuses and error categories visible so the evidence remains technically meaningful.

## Current findings

- UPN mapping: source `.local` suffix and cloud `.onmicrosoft.com` suffix were observed for the paired test user.
- PHS: the sign-in flow reached Authenticator registration; final MFA completion and a signed-in session still need evidence.
- User provisioning: a cloud user entry was observed; the source flag for that exact new user still needs confirmation.
- Group provisioning: an AD-sourced group was evidenced; the source of the newly created `finance` group still needs confirmation.
- Delta synchronization: import and synchronization stages succeeded, while AD DS export reported two `permission-issue` errors. The Entra ID Department value after the AD-side update remains to be verified.
