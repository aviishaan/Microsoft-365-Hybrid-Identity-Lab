# 04 — Password Hash Synchronization

## Configuration evidence

The Microsoft Entra Connect Sync **Ready to configure** screen explicitly lists **Enable password hash synchronization**. The operator also confirmed that PHS was enabled and that users could sign in using their on-premises Active Directory password.

Screenshot: [Ready to configure](../Screenshots/Entra-Connect/03-ready-to-configure.jpg).

## What this demonstrates

Password Hash Synchronization synchronizes password hash data from on-premises Active Directory to Microsoft Entra ID. Users can use the same password for on-premises and cloud resources without deploying separate authentication infrastructure for cloud sign-in. Passwords are not sent to Microsoft Entra ID or stored there in clear text.

PHS and the user's sign-in identifier are separate concerns. If the on-premises UPN suffix is non-routable or unverified, the cloud UPN may be changed to the tenant's default `.onmicrosoft.com` suffix. See [07 — UPN and Sign-in Considerations](07-UPN-and-Sign-in-Considerations.md).

## Password change test — current evidence

The latest lab screenshots show this sequence:

1. An AD DS **Reset Password** dialog was opened for the lab user.
2. The corresponding cloud sign-in page showed the tenant UPN and a password entered (the identifier and password are redacted).
3. The next captured page was the Microsoft Authenticator registration prompt.

This sequence supports that the cloud authentication flow advanced beyond the password-entry page and reached the MFA-registration stage. The screenshots do **not** show the Authenticator setup being completed or a final signed-in session. The reset dialog itself was captured before its confirmation action, so the exact reset confirmation is not independently visible.

Screenshots are indexed under [PHS test evidence](../Screenshots/Testing/PHS/README.md).

## Current assessment

**Partially evidenced.** PHS is enabled and password-based sign-in has been operator-confirmed in the lab. The latest visual sequence is consistent with the new credential being accepted far enough to reach MFA registration, but final sign-in validation remains outstanding.

## Validation to complete

- Confirm the AD password reset operation was committed.
- Use the exact cloud UPN shown on the synchronized Entra ID user.
- Complete Authenticator enrollment using the live QR code only in the private lab session.
- Finish sign-in and confirm the cloud application/home page is reached.
- Record the result and time without capturing passwords, QR codes, tokens, or recovery codes.

Never upload an original Authenticator enrollment QR code to GitHub. The public evidence image has its QR region fully covered.

## Microsoft reference

- [Microsoft Entra Connect user sign-in options — Password hash synchronization](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/plan-connect-user-signin)
