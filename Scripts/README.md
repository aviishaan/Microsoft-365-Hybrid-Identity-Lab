# PowerShell Scripts

## Get-HybridIdentityHealth.ps1

A read-only diagnostic script for a server hosting Microsoft Entra Connect Sync.

### What it checks

- Whether the ADSync module is available.
- The ADSync module version.
- Selected synchronization scheduler settings.
- Current connector activity returned by `Get-ADSyncConnectorRunStatus`.

### What it does not do

- It does not start or stop a synchronization cycle.
- It does not enable or disable the scheduler.
- It does not modify AD DS or Microsoft Entra ID objects.
- It does not confirm that all previous synchronization runs completed successfully.
- It does not replace review of Synchronization Service Manager or Entra Connect Health.

### Run

Open PowerShell on the Microsoft Entra Connect Sync server and execute:

```powershell
.\Get-HybridIdentityHealth.ps1
```

Review output before sharing it externally because operational details such as computer and connector names may be sensitive.
