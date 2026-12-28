# Microsoft 365 Hybrid Identity Lab

A hands-on lab documenting the integration of on-premises Active Directory Domain Services (AD DS) with Microsoft Entra ID using Microsoft Entra Connect Sync.

> **Project status:** Core hybrid identity configuration is documented. Initial validation has produced useful evidence, including a confirmed UPN transformation, an AD-sourced group in Entra ID, and a synchronization run with both successful stages and permission-related export errors.

## Objectives

- Connect an on-premises AD DS domain to a Microsoft Entra ID tenant.
- Configure directory synchronization with Microsoft Entra Connect Sync.
- Enable Password Hash Synchronization (PHS).
- Synchronize directory identities to Microsoft Entra ID.
- Validate user, group, UPN, password, and attribute synchronization.
- Document operational PowerShell commands and troubleshooting.

## Lab facts and evidence

| Item | Recorded value / status |
|---|---|
| AD DS domain shown in the wizard | `ALPTECH.LOCAL` |
| Synchronization tool | Microsoft Entra Connect Sync |
| Password Hash Synchronization | Enabled in the captured configuration. The operator previously reported successful password-based sign-in; the latest documented reset/sign-in sequence reached Authenticator enrollment, while final MFA completion remains uncaptured |
| Entra ID user list | 17 users shown in an earlier captured view; visible rows showed **On-premises sync = Yes** |
| Entra ID group list | An earlier view showed 18 groups; a later view showed 19, with a `finance` group visible |
| UPN transformation | A paired AD/Entra user example showed the source `.local` UPN suffix represented with the tenant `.onmicrosoft.com` suffix in the cloud |
| Delta synchronization | Delta import and synchronization stages showed success; one AD DS connector export later showed two `permission-issue` errors |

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

## Validation summary

| Test area | Current assessment |
|---|---|
| UPN handling | **Passed for the captured example:** AD used `.local`; Entra ID showed the tenant `.onmicrosoft.com` suffix |
| Password Hash Synchronization | **Partially evidenced:** after password entry, the sign-in flow advanced to Authenticator registration; final MFA completion and signed-in session were not captured |
| User provisioning | **Partially evidenced:** an AD user creation summary and a corresponding cloud user list entry were captured; explicit source status for that new user still needs confirmation |
| Group synchronization | **Source confirmed for an existing group:** `GG-Engineering` showed **Windows Server AD** as its source; the newly configured `finance` group appeared in the cloud list but its source was not shown |
| Attribute update | AD Department changed from `Engineering` to `HR`; the resulting Entra ID attribute value has not yet been captured |
| Delta synchronization | **Mixed result:** import and sync stages succeeded; AD DS export reported two permission-related errors |

Detailed steps and statuses are recorded in [Test Plan and Results](Documentation/08-Test-Plan-and-Results.md).

## Security and privacy

Published screenshot evidence is sanitized. Personal names, UPNs, tenant labels, object IDs, service-account identifiers, and internal endpoints are masked where applicable. An Authenticator enrollment QR code is fully redacted because it contains sensitive enrollment material. Never commit passwords, tokens, recovery codes, unredacted QR codes, production exports, or tenant secrets.

## Evidence still to capture

- A synchronized test user's **On-premises sync = Yes** status in Entra ID.
- Entra ID Department value after the AD change to `HR`.
- Final successful sign-in after completing Authenticator registration.
- Source/on-premises details for the newly created `finance` group.
- Detailed error text for the two AD DS connector export `permission-issue` records.
- Windows Server, Entra Connect Sync, and PowerShell versions.
- The selected synchronization scope and detailed authentication configuration.

## Disclaimer

This is a personal learning and portfolio lab, not a Microsoft reference architecture or production deployment guide. Review current Microsoft documentation and security requirements before applying similar settings in production.
