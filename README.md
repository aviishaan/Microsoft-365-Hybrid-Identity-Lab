# Microsoft 365 Hybrid Identity Lab

A hands-on lab documenting the integration of on-premises Active Directory Domain Services (AD DS) with Microsoft Entra ID using Microsoft Entra Connect Sync.

> **Project status:** Initial implementation evidence documented. This repository distinguishes screenshot-backed observations from operator-confirmed test results and outstanding evidence.

## Objectives

- Connect an on-premises AD DS domain to a Microsoft Entra ID tenant.
- Configure directory synchronization with Microsoft Entra Connect Sync.
- Enable Password Hash Synchronization (PHS).
- Synchronize directory identities to Microsoft Entra ID.
- Validate synchronization and document operational PowerShell commands.
- Explain UPN suffix and hybrid sign-in considerations.

## Lab facts and evidence

| Item | Recorded value / status |
|---|---|
| AD DS domain shown in the wizard | `ALPTECH.LOCAL` |
| Synchronization tool | Microsoft Entra Connect Sync |
| Password Hash Synchronization | Enabled in the captured configuration; operator confirmed that users could sign in using their AD password |
| Entra ID user list | 17 users shown in the captured view; visible rows showed **On-premises sync = Yes** |
| Entra ID group list | 18 groups shown in the captured view |
| Delta synchronization | `Start-ADSyncSyncCycle -PolicyType Delta` returned `Success` |

Counts are point-in-time observations from the submitted screenshots, not claims about the current tenant state.

## Logical architecture

```mermaid
flowchart LR
    subgraph OnPrem["On-premises environment"]
        AD["Active Directory Domain Services<br/>ALPTECH.LOCAL"]
        Connect["Microsoft Entra Connect Sync"]
        AD -->|"Directory objects and attributes"| Connect
    end
    subgraph Cloud["Microsoft cloud"]
        Entra["Microsoft Entra ID"]
        Identities["Synchronized identities"]
        Entra --> Identities
    end
    Connect -->|"Directory synchronization"| Entra
    Connect -->|"Password Hash Synchronization (PHS)"| Entra
```

This is a logical overview, not a network topology. Hostnames, IP addresses, product versions, OU scope, and network paths have not yet been captured and are not assumed.

## Repository structure

- `Documentation/` — architecture, configuration, synchronization, validation, and troubleshooting notes.
- `Diagrams/` — editable architecture diagram source.
- `Scripts/` — read-only PowerShell health check.
- `Screenshots/` — redacted screenshots from the lab; see the [screenshot index](Screenshots/README.md).

## Implementation summary

1. The Entra Connect Sync wizard was supplied with an AD DS enterprise administrator credential.
2. The AD DS UPN suffix shown was `alptech.local`. The wizard indicated that it was not added as a verified Microsoft Entra ID domain.
3. The captured wizard continued without matching every UPN suffix to a verified domain. It displayed a warning about sign-in when the suffix does not match a verified domain.
4. The Ready to configure page showed Password Hash Synchronization enabled and the initial synchronization option selected.
5. The operator confirmed that PHS was enabled and that users could sign in using their AD password.
6. A Delta synchronization command returned `Success`.

See the [documentation index](Documentation/README.md) for implementation details, test plans, operational procedures, and troubleshooting.

## Security and privacy

Screenshots committed here are intended to have personal account labels, email/UPN values, and object identifiers redacted. The lab domain name is retained as a lab identifier. Never commit passwords, tokens, recovery codes, production exports, or tenant secrets.

## Evidence still to capture

- AD Users and Computers showing the OU structure, with values anonymized.
- Entra Connect Synchronization Service and connector status.
- A sanitized synchronized user's source/on-premises details.
- A sanitized synchronized group's source details. The current group-list screenshot shows the count, not the synchronization source of every group.
- Windows Server, Entra Connect Sync, and PowerShell versions.
- The selected synchronization scope and detailed authentication configuration.
- A sanitized sign-in test record.
- A repeatable create/update/disable lifecycle test.

## Disclaimer

This is a personal learning and portfolio lab, not a Microsoft reference architecture or production deployment guide. Review current Microsoft documentation and security requirements before applying similar settings in production.
