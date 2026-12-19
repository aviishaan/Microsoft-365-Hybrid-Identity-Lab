[CmdletBinding()]
param()

<#
.SYNOPSIS
    Collects a read-only health snapshot from a Microsoft Entra Connect Sync server.

.DESCRIPTION
    Checks whether the ADSync module is available, reads scheduler settings,
    and reports current connector activity. This script does not start, stop,
    or modify synchronization, scheduler, connector, or directory settings.

.NOTES
    Run on the server hosting Microsoft Entra Connect Sync.
    Review output before sharing it; connector names and environment details
    may be considered internal operational information.
#>

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

function Write-Section {
    param(
        [Parameter(Mandatory = $true)]
        [string] $Title
    )

    Write-Host ''
    Write-Host ('=' * 68) -ForegroundColor DarkGray
    Write-Host $Title -ForegroundColor Cyan
    Write-Host ('=' * 68) -ForegroundColor DarkGray
}

Write-Section -Title 'Microsoft Entra Connect Sync - Read-only Health Check'
Write-Host ('Computer: {0}' -f $env:COMPUTERNAME)
Write-Host ('Collected: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))

try {
    $module = Get-Module -ListAvailable -Name ADSync |
        Sort-Object Version -Descending |
        Select-Object -First 1

    if ($null -eq $module) {
        throw 'The ADSync PowerShell module was not found. Run this script on the Microsoft Entra Connect Sync server and verify the installation.'
    }

    Import-Module ADSync -ErrorAction Stop

    Write-Section -Title 'ADSync Module'
    Write-Host ('Module version: {0}' -f $module.Version)
}
catch {
    Write-Error ('Unable to load ADSync: {0}' -f $_.Exception.Message)
    exit 2
}

Write-Section -Title 'Scheduler Configuration'

try {
    $scheduler = Get-ADSyncScheduler -ErrorAction Stop

    $schedulerProperties = @(
        'SyncCycleEnabled',
        'SyncCycleInProgress',
        'NextSyncCyclePolicyType',
        'NextSyncCycleStartTime',
        'AllowedSyncCycleInterval',
        'CurrentlyEffectiveSyncCycleInterval'
    )

    foreach ($propertyName in $schedulerProperties) {
        $property = $scheduler.PSObject.Properties[$propertyName]

        if ($null -ne $property) {
            '{0}: {1}' -f $propertyName, $property.Value | Write-Host
        }
    }
}
catch {
    Write-Warning ('Could not read scheduler configuration: {0}' -f $_.Exception.Message)
}

Write-Section -Title 'Current Connector Activity'

try {
    $connectorRuns = @(Get-ADSyncConnectorRunStatus -ErrorAction Stop)

    if ($connectorRuns.Count -eq 0) {
        Write-Host 'No active connector run was returned at the time of this check.'
    }
    else {
        $connectorRuns | Format-List *
    }
}
catch {
    Write-Warning ('Could not read connector activity: {0}' -f $_.Exception.Message)
}

Write-Section -Title 'Validation Notes'
Write-Host 'This script is read-only. It does not trigger a synchronization cycle.'
Write-Host 'A quiet connector status does not prove that previous runs completed successfully.'
Write-Host 'Review Synchronization Service Manager > Operations for run history and errors.'
Write-Host 'Validate expected objects and attributes in Microsoft Entra ID separately.'
