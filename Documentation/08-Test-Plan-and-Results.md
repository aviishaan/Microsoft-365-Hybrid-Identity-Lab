# 08 — Test Plan and Results

## Purpose

This document defines repeatable tests for the hybrid identity lab. It separates evidence already captured from tests that still need to be executed in a live lab.

A test must not be marked **Passed** merely because a synchronization command was accepted. Confirm the result at the destination and record the evidence.

## Test status definitions

- **Passed** — the test was executed and the expected outcome was verified.
- **Failed** — the observed outcome did not match the expected outcome.
- **Pending** — the test has not yet been executed or its evidence has not yet been captured.
- **Operator-confirmed** — the lab operator reported the outcome, but a supporting test record or screenshot is not included yet.

## Test cases

| ID | Scenario | Procedure (summary) | Expected result | Current status |
|---|---|---|---|---|
| T01 | New AD user provisioning | Create a non-privileged test user in a synchronized OU; run a Delta cycle; inspect Entra ID | A matching cloud identity appears with on-premises sync indicated | Pending |
| T02 | User attribute update | Change a harmless test attribute in AD DS; synchronize; inspect the cloud identity | The selected attribute reflects the source change | Pending |
| T03 | Group provisioning | Create a test security group in a synchronized OU; synchronize; inspect Entra ID | The group appears in Entra ID with the expected source | Pending |
| T04 | Group membership update | Add a test user to the test group; synchronize; inspect membership | The membership change is reflected in the cloud | Pending |
| T05 | Password Hash Synchronization | Change a test user's AD password; allow PHS to process; sign in using the correct cloud sign-in name | The new AD password works for the cloud account | Operator-confirmed for the lab generally; a repeatable test record is pending |
| T06 | Manual Delta cycle | Run `Start-ADSyncSyncCycle -PolicyType Delta` and inspect subsequent connector operations | The request is accepted and the expected import, sync, and export operations complete | Command returned `Success` in the captured screenshot; end-to-end run-history evidence is pending |
| T07 | UPN suffix handling | Inspect a test user's source UPN and resulting Entra ID UPN when the source suffix is non-routable | The resulting cloud sign-in name is understood and documented | Warning observed for `alptech.local`; exact test user's cloud UPN is pending |
| T08 | Synchronization scope | Place a test object inside and outside the configured synchronization scope; compare results | Only objects within the configured scope are synchronized | Pending; the selected OU/scope has not yet been documented |

## Evidence already available

- The Entra Connect wizard showed the AD DS domain `ALPTECH.LOCAL`.
- The Ready to configure page showed Password Hash Synchronization enabled.
- The operator confirmed that users could sign in using their AD password.
- The Entra ID screenshot showed 17 users in the captured view, with visible rows reporting **On-premises sync = Yes**.
- The Entra ID group list showed 18 groups. This count alone does not prove that every group is synchronized from AD DS.
- The PowerShell screenshot showed a Delta cycle command returning `Success`.

See the [screenshot index](../Screenshots/README.md) for the corresponding image files.

## Test record template

Copy this block for each real test execution:

```text
Test ID:
Date and time:
Lab version / server:
Source object (sanitized):
Preconditions:
Steps performed:
Expected result:
Actual result:
Status: Passed / Failed / Pending
Evidence file:
Notes:
```

## Safe testing rules

- Use dedicated, non-privileged test accounts.
- Never record passwords, password hashes, access tokens, recovery codes, or live authentication secrets.
- Sanitize UPNs, names, tenant details, object IDs, and internal hostnames before committing evidence.
- Do not use real employee accounts or production groups for destructive tests.
- Disable or delete only disposable test objects, and record the source and expected cloud-side behavior before testing.

## Completion criteria

The test plan is complete when each applicable test has a dated result, supporting evidence, and a clear explanation of any deviations. Tests that cannot be run because the lab is unavailable remain **Pending**.
