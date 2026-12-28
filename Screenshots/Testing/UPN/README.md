# UPN Test Evidence

Upload the two sanitized screenshots for the non-routable UPN test here.

| Expected filename | Evidence |
|---|---|
| `08-ad-upn-source.jpg` | AD DS PowerShell output showing the source UPN suffix (mask the test user's real name and UPN). |
| `09-cloud-upn-result.jpg` | Microsoft Entra ID user overview showing the resulting cloud UPN (mask user name, tenant name, UPN, and Object ID). |

Expected test comparison: the AD DS source UPN uses the internal `.local` suffix, while the cloud UPN uses the tenant's `.onmicrosoft.com` suffix.

Do not upload screenshots containing real personal identifiers.
