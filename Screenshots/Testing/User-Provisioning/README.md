# User Provisioning Test Evidence

The sanitized AD DS user creation and cloud user-list screenshots are stored in this folder.

| Screenshot | Evidence |
|---|---|
| [13 — AD user creation summary](13-ad-user-creation-summary.jpg) | AD DS user creation summary in the lab OU |
| [14 — Cloud user list](14-cloud-user-list.jpg) | Microsoft 365 user list showing a corresponding cloud user entry |

**Current assessment:** The account appears in the cloud list, but the screenshot does not show the source flag for that exact user.

**Next evidence:** Capture the user's Entra ID properties with **On-premises sync = Yes**, with all user and tenant identifiers redacted.
