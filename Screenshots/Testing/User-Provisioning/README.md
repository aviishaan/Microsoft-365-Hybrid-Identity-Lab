# User Provisioning Test Evidence

Upload sanitized screenshots for creating an on-premises user and verifying its presence in Microsoft 365 / Microsoft Entra ID.

| Expected filename | Evidence |
|---|---|
| `13-ad-user-creation-summary.jpg` | AD DS user creation summary. Mask the real display name and UPN if they identify a real person. |
| `14-cloud-user-list.jpg` | Microsoft 365 or Entra ID user list showing the corresponding cloud account. Mask all names, email addresses, UPNs, tenant labels, and identifiers not required to understand the test. |

The cloud list alone may not prove source-of-authority. Where possible, add a separate sanitized Entra ID user-properties screenshot showing **On-premises sync = Yes**.
