# 01 — Architecture

## Purpose

This lab documents a basic hybrid identity path between on-premises Active Directory Domain Services (AD DS) and Microsoft Entra ID using Microsoft Entra Connect Sync.

## Logical components

| Component | Role | Evidence |
|---|---|---|
| Active Directory Domain Services | Source directory for on-premises identities | AD DS enterprise administrator credential step in the wizard; operator confirms the environment was connected |
| Microsoft Entra Connect Sync | Reads and synchronizes directory information | Configuration wizard screenshots |
| Microsoft Entra ID | Cloud directory receiving synchronized identities | User and group list screenshots |
| Password Hash Synchronization | Synchronizes password hash data for cloud authentication | Enabled in the captured wizard; operator confirms password-based sign-in worked |

## Logical flow

1. User and group objects are maintained in on-premises AD DS.
2. Microsoft Entra Connect Sync reads directory information through its AD DS connector.
3. Synchronization rules and scope determine which objects and attributes are synchronized.
4. Microsoft Entra ID receives the synchronized identity objects.
5. With Password Hash Synchronization enabled, password hash data is synchronized for cloud authentication.

See the editable [architecture diagram source](../Diagrams/hybrid-identity-architecture.mmd).

## Known lab identifier

The AD DS UPN suffix shown in the wizard is `alptech.local`. The wizard reports the suffix as **Not Added** in Microsoft Entra ID. This is relevant to sign-in configuration and is discussed in [07 — UPN and Sign-in Considerations](07-UPN-and-Sign-in-Considerations.md).

## Details not yet captured

- Domain controller and Entra Connect host names
- Server operating system versions
- Entra Connect Sync version
- AD DS forest and domain functional levels
- OU structure and synchronization filtering
- Detailed authentication and synchronization options beyond the confirmed PHS setting
- Firewall, proxy, DNS, and outbound connectivity requirements
- High availability or staging-mode design

No hostnames, IP addresses, or network paths are assumed in this document.
