# 02 — Active Directory Domain Services

## Scope

Active Directory Domain Services is the on-premises directory source in this hybrid identity lab.

## Evidence available

- The Microsoft Entra Connect Sync wizard reached the **Connect to AD DS** step.
- The submitted screenshot showed a domain-qualified administrative account. Account name and password have been redacted in the repository copy.
- The AD DS domain identifier shown in the wizard was `ALPTECH.LOCAL`.

Screenshot: [Connect to AD DS](../Screenshots/Entra-Connect/01-connect-to-ad-ds.webp).

The screenshot documents the credential-entry step. It does not expose or document the password and must never be used to infer or publish a password.

## Configuration details to add

The current screenshots do not document the AD DS object model. Add the following evidence during a future lab session:

1. Domain and forest overview.
2. Organizational Unit (OU) tree.
3. A sanitized example user and its UPN.
4. A sanitized security group and membership.
5. OU filtering/synchronization scope selected in Entra Connect.
6. Attribute transformations or custom synchronization rules, if configured.

## Suggested validation commands

Run these commands in an elevated PowerShell session with the Active Directory module available:

```powershell
Get-ADDomain
Get-ADForest
Get-ADOrganizationalUnit -Filter * |
    Select-Object Name, DistinguishedName

Get-ADUser -Filter * -Properties UserPrincipalName |
    Select-Object SamAccountName, UserPrincipalName
```

Review command output before saving it. Replace personal names, UPNs, distinguished names, and internal identifiers with sample values in public documentation.

## Current evidence gap

No AD Users and Computers screenshot or sanitized PowerShell inventory is included yet. The OU design, user attributes, and group membership model remain to be documented.
