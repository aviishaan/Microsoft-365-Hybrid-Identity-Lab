# 09 — Operational Runbook

## Purpose

This runbook describes routine checks and a controlled manual Delta synchronization for Microsoft Entra Connect Sync.

## Execution context

Run the commands on the server hosting Microsoft Entra Connect Sync, using an account authorized to inspect the synchronization service. Use an elevated PowerShell session where required by the server configuration.

Do not run commands against a production environment without following its change-management process.

## 1. Load the ADSync module

```powershell
Import-Module ADSync
```

If the module cannot be found, confirm that Microsoft Entra Connect Sync is installed on the current server and that the PowerShell session is running in the appropriate environment.

## 2. Review scheduler configuration

```powershell
Get-ADSyncScheduler
```

Review properties such as:

- `SyncCycleEnabled`
- `SyncCycleInProgress`
- `NextSyncCyclePolicyType`
- `NextSyncCycleStartTime`
- `AllowedSyncCycleInterval`
- `CurrentlyEffectiveSyncCycleInterval`

The scheduler output describes scheduling configuration and current state. It does not by itself prove that the last export completed without errors.

## 3. Check connector activity

```powershell
Get-ADSyncConnectorRunStatus
```

This command reports connector run activity. No returned active run should not be interpreted as proof that all previous runs succeeded.

For historical results and import/synchronization/export details, open **Synchronization Service** (Synchronization Service Manager) on the Entra Connect server and review the **Operations** tab.

## 4. Trigger a manual Delta synchronization

Use this only when a manual cycle is appropriate and permitted by the lab or production change process:

```powershell
Start-ADSyncSyncCycle -PolicyType Delta
```

A Delta cycle processes changes since the previous synchronization cycle. The Microsoft documentation describes the Delta cycle as delta import on connectors, delta synchronization, and export.

A command response such as `Success` confirms that the cycle request was accepted. Continue to the Operations view and validate the run outcome and any errors.

## 5. Delta versus Initial synchronization

- **Delta** is the normal choice for processing routine changes already covered by the existing synchronization rules and imported attributes.
- **Initial** triggers a full synchronization cycle. It can take significantly longer and is required for certain configuration changes, such as changes to synchronization rules or scope that require a full import/full sync.

Do not use an Initial cycle as a generic troubleshooting step. First identify what changed and follow the Microsoft guidance for the required sync steps.

## 6. Operational validation checklist

- [ ] ADSync module loads successfully.
- [ ] Scheduler settings are reviewed.
- [ ] Connector activity is checked.
- [ ] Manual Delta cycle is only triggered when appropriate.
- [ ] Operations history is reviewed after the cycle.
- [ ] Expected objects and attributes are verified in Microsoft Entra ID.
- [ ] Any synchronization errors are documented and investigated.

## Microsoft references

- [Microsoft Entra Connect Sync: Scheduler](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/how-to-connect-sync-feature-scheduler)
- [ADSync PowerShell reference](https://learn.microsoft.com/en-us/entra/identity/hybrid/connect/reference-connect-adsync)
