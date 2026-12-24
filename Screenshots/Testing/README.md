# Test Execution Evidence

The latest test evidence is grouped by test area. The files are provided in the companion `Hybrid-Identity-Test-Evidence-Redacted.zip` bundle. Extract the archive at the repository root; the archive contains this `Screenshots/Testing/` folder structure.

| File | What it shows | Interpretation |
|---|---|---|
| `UPN/08-ad-upn-source.jpg` | AD DS PowerShell result with a generic user and `.local` UPN suffix | Source UPN evidence |
| `UPN/09-cloud-upn-result.jpg` | Entra ID user overview with generic identity and `.onmicrosoft.com` UPN | Cloud UPN result |
| `PHS/10-ad-password-reset-dialog.jpg` | AD DS password reset dialog | Reset workflow opened; dialog confirmation is not visible |
| `PHS/11-cloud-password-entry.jpg` | Microsoft cloud password-entry page | Password-entry stage |
| `PHS/12-authenticator-enrollment-qr-redacted.jpg` | Authenticator registration page with the QR area fully covered | MFA enrollment stage; QR secret is not published |
| `User-Provisioning/13-ad-user-creation-summary.jpg` | AD DS user creation summary | Source user creation workflow |
| `User-Provisioning/14-cloud-user-list.jpg` | Microsoft 365 user list with names and sign-in identifiers hidden | Corresponding cloud user listing |
| `Group-Provisioning/15-ad-security-group-creation.jpg` | AD DS group creation configuration for `finance` | Global / Security group configuration |
| `Group-Provisioning/16-entra-group-list.jpg` | Entra ID group list with `finance` visible and object IDs hidden | Cloud group-list observation |
| `Group-Provisioning/17-synchronized-group-source.jpg` | User's group view showing `GG-Engineering` source as Windows Server AD | AD-sourced group evidence |
| `Delta-Sync/18-ad-department-change.jpg` | AD DS Department changed from `Engineering` to `HR` | Source-side attribute change |
| `Delta-Sync/19-connector-operations-export-errors.jpg` | Connector operation history and two redacted `permission-issue` errors | Mixed synchronization result; error details still need investigation |

## Redaction notes

- User names, UPNs, tenant-specific labels, object IDs, service-account values, and internal endpoints have been masked or replaced with generic values.
- The Authenticator QR code is a sensitive enrollment secret and is completely covered in the published evidence image.
- The original unredacted screenshots must not be uploaded to a public repository.
