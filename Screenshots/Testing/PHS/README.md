# Password Hash Synchronization (PHS) Test Evidence

The sanitized password-change and cloud sign-in sequence is stored in this folder.

| Screenshot | Evidence |
|---|---|
| [10 — AD password reset dialog](10-ad-password-reset-dialog.jpg) | AD DS password reset dialog; password values are obscured |
| [11 — Cloud password entry](11-cloud-password-entry.jpg) | Cloud sign-in page with the account identifier and password obscured |
| [12 — Authenticator enrollment](12-authenticator-enrollment-qr-redacted.jpg) | Authenticator registration page with the entire QR region covered |

**Current assessment:** The captured flow reached Authenticator registration. The screenshots do not prove completion of MFA enrollment or a final signed-in session.

**Security:** Never upload the original Authenticator QR code, setup key, recovery codes, passwords, or tokens.
