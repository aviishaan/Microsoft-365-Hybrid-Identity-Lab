# 08 — Test Plan and Results

## Purpose

This document records tests executed in the hybrid identity lab. It distinguishes screenshots, operator confirmations, and still-missing validation evidence.

A successful command response alone does not establish that every connector stage and every object export completed successfully.

## Test status definitions

- **Passed** — the expected outcome is directly evidenced.
- **Partially validated** — part of the workflow is evidenced, but one or more important checks remain.
- **Mixed result** — some synchronization stages succeeded while another stage reported errors.
- **Pending** — the test has not yet been completed or the destination-side result is missing.
- **Failed** — the observed outcome did not match the expected result.

## Executed test results

| ID | Scenario | Observed result | Status |
|---|---|---|---|
| T01 | New AD user provisioning | An AD DS user creation summary was captured; a later Microsoft 365 user list showed a corresponding user entry with a tenant `.onmicrosoft.com` sign-in suffix. The specific user's **On-premises sync** property was not shown. | Partially validated |
| T02 | User attribute update | AD DS Department was changed from `Engineering` to `HR`. The updated Department value was not captured in Entra ID. | Pending cloud-side validation |
| T03 | New group provisioning | AD DS wizard showed a `finance` **Global Security** group configuration; a later Entra ID group list showed `finance` and 19 groups. The cloud source for this particular group was not shown. | Partially validated |
| T04 | Group membership update | No before/after membership-change test was captured. | Pending |
| T05 | Password Hash Synchronization | A password reset dialog was captured; the cloud sign-in flow progressed from password entry to Microsoft Authenticator registration. Final MFA completion and a signed-in session were not captured. | Partially validated |
| T06 | Delta synchronization and connector operations | Delta Import and Delta Synchronization stages succeeded; Entra ID Export succeeded; AD DS Export ended as `completed-export-errors` with two `permission-issue` entries. | Mixed result |
| T07 | UPN suffix handling | Paired AD/Entra screenshots showed the source `.local` UPN suffix and the cloud `.onmicrosoft.com` suffix for the corresponding lab user. | Passed for the captured example |
| T08 | Synchronization scope | The configured OU/scope and an out-of-scope test have not been documented. | Pending |
| T09 | AD-sourced group in cloud | The Entra ID user Groups view showed `GG-Engineering` as Security / Assigned with Source **Windows Server AD**. | Passed for this group |

## Detailed findings

### T01 — User provisioning

The AD DS wizard screenshot shows the new user creation summary in an Engineering OU. A later Microsoft 365 user list contains a corresponding user entry. This demonstrates that a similarly identified account appeared in the cloud list, but the list does not expose its synchronization source.

**Next evidence:** Open the specific user in Microsoft Entra admin center and capture **On-premises sync = Yes** with personal identifiers redacted.

### T02 — Department attribute update

The AD DS PowerShell screenshot shows the Department value changing from `Engineering` to `HR`. The cloud-side Department value was not captured.

**Next evidence:** Open the same synchronized user in Entra ID, inspect the Department property, and capture the resulting value. Do not mark the test Passed until it matches the intended source value.

### T03 and T09 — Group provisioning and source

The AD DS wizard showed a group named `finance` configured as **Global** and **Security**. A later Entra ID group list showed a `finance` group and a count of 19. However, the source column was not visible for `finance`.

A separate Entra ID user Groups view showed `GG-Engineering` with Group type **Security**, Membership type **Assigned**, and Source **Windows Server AD**. This confirms that at least this displayed group is sourced from on-premises AD DS.

**Next evidence:** Open `finance` in Entra ID and confirm its source/on-premises details.

### T05 — Password Hash Synchronization

The screenshots show a password reset dialog, a cloud password-entry page, and the next-stage Microsoft Authenticator registration prompt. The flow progressed beyond the password-entry page, but the images do not show completion of MFA enrollment or the final signed-in session.

**Next evidence:** Complete the Authenticator registration privately in the lab, finish sign-in, and capture a sanitized confirmation page. Never publish the original QR code or recovery information.

### T06 — Delta synchronization and export errors

The Synchronization Service Manager history showed successful AD DS and Entra ID Delta Import and Delta Synchronization stages. The Entra ID connector Export showed success. The AD DS connector Export showed `completed-export-errors` and two error entries marked `permission-issue`.

The error object identifiers, service-account value, and server endpoint are redacted. The exact error details have not yet been captured.

**Next evidence:** Open each `permission-issue` entry, record its exact error code/message, and inspect whether the affected objects are related to the current test. Do not change connector permissions until the error details and required permissions have been identified.

## Screenshot evidence

The redacted image bundle is organized under [Screenshots/Testing](../Screenshots/Testing/README.md). The original Authenticator QR code is not included; only a version with the QR region fully covered is part of the evidence bundle.

## Test record template

Use this template for future executions:

```text
Test ID:
Date and time:
Lab version / server:
Source object (sanitized):
Preconditions:
Steps performed:
Expected result:
Actual result:
Status: Passed / Partially validated / Mixed result / Pending / Failed
Evidence file:
Notes:
```

## Safe testing rules

- Use dedicated, non-privileged test accounts.
- Never record passwords, password hashes, access tokens, QR enrollment codes, or recovery codes.
- Sanitize UPNs, names, tenant details, object IDs, service accounts, and internal hostnames before committing screenshots.
- Do not use real employee accounts or production groups for destructive tests.
- Disable or delete only disposable test objects, and record the source and expected cloud-side behavior before testing.
