# 10 — Troubleshooting Runbook

## Purpose

This runbook provides a structured approach to common Microsoft Entra Connect Sync issues. The scenarios below are general troubleshooting patterns; only the `.local` UPN warning and the successful Delta command are directly evidenced in the current lab screenshots.

## Troubleshooting workflow

1. Identify the affected object or synchronization component.
2. Record the exact error code and message.
3. Check the source object in AD DS.
4. Review connector and synchronization operations.
5. Check the corresponding Entra ID object or synchronization error.
6. Apply the smallest safe correction.
7. Run the required synchronization steps.
8. Verify the result and retain sanitized evidence.

## Scenario 1 — Non-routable or unverified UPN suffix

**Observed in this lab:** The wizard showed `alptech.local` as an AD DS UPN suffix and **Not Added** as a Microsoft Entra ID domain.

**Why it matters:** A non-routable suffix such as `.local` cannot be verified as a public domain. Microsoft documents that such UPNs are synchronized using the tenant's default `.onmicrosoft.com` suffix. The cloud sign-in name can therefore differ from the original on-premises UPN.

**Diagnostic steps:**

1. Inspect the user's `userPrincipalName` in AD DS.
2. Inspect the synchronized user's UPN in Microsoft Entra ID.
3. Confirm which sign-in identifier is expected for the cloud account.
4. Review whether the organization owns and has verified a suitable custom domain.

**Resolution approach:** For a clean hybrid sign-in experience, use a domain that the organization owns and can verify. Add it as an alternate UPN suffix in AD DS, update test users, synchronize, and verify the resulting cloud UPN.

Do not change production UPNs without impact assessment and an approved change.

## Scenario 2 — Duplicate attribute synchronization errors

**Typical symptoms:** Synchronization errors report duplicate values for attributes such as `userPrincipalName` or `proxyAddresses`.

**Diagnostic steps:**

1. Record the exact error code and conflicting attribute.
2. Identify the source AD DS object and the conflicting cloud or directory object.
3. Search for duplicate values in the relevant source directories.
4. Review Microsoft Entra Connect Health or the synchronization error details.

**Resolution approach:** Determine which object should own the value, correct the source data according to the identity-management design, synchronize, and verify that the error clears. Do not delete or hard-match objects without understanding source-of-authority and object lifecycle implications.

## Scenario 3 — No expected synchronization after a Delta request

**Possible causes:** The object may be outside the configured scope, the scheduler may be disabled, a connector operation may still be running, or an import/sync/export error may have occurred.

**Diagnostic steps:**

1. Run `Get-ADSyncScheduler`.
2. Run `Get-ADSyncConnectorRunStatus`.
3. Review the Operations tab in Synchronization Service Manager.
4. Confirm the object's OU and filtering scope.
5. Review the specific error details before changing configuration.

**Resolution approach:** Correct the identified cause, then run the synchronization steps required for that type of change. A successful command response alone is not proof of end-to-end synchronization.

## Scenario 4 — Password Hash Synchronization concern

**Possible symptoms:** A user can see the cloud identity but cannot authenticate with the expected password.

**Diagnostic steps:**

1. Confirm that Password Hash Synchronization is enabled in the actual Entra Connect configuration.
2. Confirm that the user is in synchronization scope.
3. Check synchronization and password synchronization health using the available Microsoft tools.
4. Confirm the exact cloud sign-in UPN; it may differ from the on-premises UPN when the source suffix is non-routable.
5. Perform a controlled test using a dedicated non-privileged account.

**Resolution approach:** Resolve the underlying synchronization, scope, or sign-in-name issue. Never ask a user to send a password or store one in logs.

## Scenario 5 — ADSync PowerShell commands are unavailable

**Possible symptoms:** PowerShell reports that an ADSync cmdlet is not recognized.

**Diagnostic steps:**

1. Confirm that the session is running on the Microsoft Entra Connect Sync server.
2. Check whether the ADSync module is available.
3. Load it with `Import-Module ADSync`.
4. Re-run the required read-only command.

If the module is not installed or cannot be loaded, verify the product installation and supported administrative environment before proceeding.

## Evidence and escalation

For each incident, record:

- Date/time and affected component
- Exact error code and sanitized message
- Relevant connector operation
- Source and destination object type (without personal identifiers)
- Actions performed
- Final validation result

## Microsoft references

- [Troubleshoot errors during synchronization](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/tshoot-connect-sync-errors)
- [Diagnose duplicated attribute synchronization errors](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/how-to-connect-health-diagnose-sync-errors)
- [Microsoft Entra Connect Sync: Scheduler](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/how-to-connect-sync-feature-scheduler)
- [ADSync PowerShell reference](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/reference-connect-adsync)
