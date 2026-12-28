# 06 — Synchronization and Validation

## Delta synchronization

The submitted PowerShell screenshot shows these commands:

```powershell
Import-Module ADSync
Get-ADSyncConnectorRunStatus
Start-ADSyncSyncCycle -PolicyType Delta
```

The screenshot shows:

```text
Result
------
Success
```

Screenshot: [Delta sync command result](../Screenshots/PowerShell/07-delta-sync-success.jpg).

A successful command response indicates that the synchronization cycle request was accepted. It does not prove that every connector export completed without errors.

## Connector operations review

The later Synchronization Service Manager screenshot shows the following results in the captured operation history:

| Connector / operation | Captured status |
|---|---|
| AD DS Delta Import | Success |
| AD DS Delta Synchronization | Success |
| Microsoft Entra ID Delta Import | Success |
| Microsoft Entra ID Delta Synchronization | Success |
| Microsoft Entra ID Export | Success |
| AD DS Export | **completed-export-errors** |
| AD DS Export error list | **2** entries marked `permission-issue` |

The object distinguished names, service-account identifier, tenant connector label, and server endpoint have been redacted in the public screenshot. The exact permission error details are not visible in the capture.

Screenshot: [Connector operations with export errors](../Screenshots/Testing/Delta-Sync/19-connector-operations-export-errors.jpg).

[AD-side Department change evidence](../Screenshots/Testing/Delta-Sync/18-ad-department-change.jpg).

## Attribute update test

The PowerShell evidence shows a lab user's Department value changing from `Engineering` to `HR` in AD DS:

```powershell
Get-ADUser -Identity "<test-user>" -Properties Department |
    Select-Object Name, Department

Set-ADUser -Identity "<test-user>" -Department "HR"

Get-ADUser -Identity "<test-user>" -Properties Department |
    Select-Object Name, Department
```

The AD-side change is evidenced. The corresponding Entra ID Department value has not yet been captured, so this attribute-level test remains **Pending cloud-side validation**.

## How to interpret this run

The Delta Import and Delta Synchronization stages succeeded in the captured history, and the Microsoft Entra ID connector Export was shown as successful. The AD DS connector Export ended with two permission-related errors.

Do not describe this run as a completely clean end-to-end synchronization. The two AD DS export errors need their detailed error text inspected. They may relate to separate objects or operations; the screenshot does not establish that they caused the Department attribute test to fail.

## Suggested validation sequence

Run the following checks on the Entra Connect server:

```powershell
Import-Module ADSync

Get-ADSyncConnectorRunStatus

Get-ADSyncScheduler |
    Format-List SyncCycleEnabled, SyncCycleInProgress,
                NextSyncCyclePolicyType, NextSyncCycleStartTime

Start-ADSyncSyncCycle -PolicyType Delta
```

Then review connector operations in Synchronization Service Manager:

1. Select the relevant run.
2. Confirm import, synchronization, and export statuses for each connector.
3. Open each error detail and record the exact error code/message.
4. Verify the changed attribute on the Entra ID user.
5. Retain sanitized evidence for both successful stages and errors.

## Microsoft references

- [Microsoft Entra Connect Sync: Scheduler](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/how-to-connect-sync-feature-scheduler)
- [ADSync PowerShell reference](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/reference-connect-adsync)
