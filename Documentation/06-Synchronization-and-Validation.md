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

Screenshot: [Delta sync success](../Screenshots/PowerShell/07-delta-sync-success.jpg).

## Command purpose

- `Import-Module ADSync` loads the ADSync PowerShell module.
- `Get-ADSyncConnectorRunStatus` retrieves connector run status information.
- `Start-ADSyncSyncCycle -PolicyType Delta` triggers a delta synchronization cycle.

A successful command response indicates that the synchronization cycle request was accepted. By itself, it does not prove that every intended object and attribute was synchronized without errors.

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

Then review connector operations in Synchronization Service Manager and confirm that expected objects have no export or synchronization errors.

## Current observed results

| Check | Result |
|---|---|
| Delta synchronization command | Returned `Success` in the captured PowerShell session |
| Entra ID synchronized-users view | 17 users shown; visible rows have On-premises sync = Yes |
| Entra ID group view | 18 groups shown; individual synchronization source not demonstrated |
| PHS sign-in | Operator confirmed that an AD password successfully worked for cloud sign-in |

## Not yet evidenced

- Connector run-history details
- Import/synchronization/export error counts
- Scheduler settings
- Attribute-level validation
- A controlled create/update/disable lifecycle test

## Microsoft references

- [Microsoft Entra Connect Sync: Scheduler](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/how-to-connect-sync-feature-scheduler)
- [Microsoft Entra Connect: ADSync PowerShell reference](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/reference-connect-adsync)
