# 03 — Microsoft Entra Connect Sync

## Purpose

Microsoft Entra Connect Sync connects the on-premises AD DS directory to Microsoft Entra ID in this lab.

## Captured configuration sequence

### Connect to AD DS

The wizard displayed the **Connect to AD DS** page and requested AD DS enterprise administrator credentials. The account details have been redacted in the published screenshot.

Screenshot: [01 — Connect to AD DS](../Screenshots/Entra-Connect/01-connect-to-ad-ds.webp).

### Microsoft Entra sign-in configuration

The wizard displayed the on-premises UPN suffix `alptech.local` and indicated that it was **Not Added** as a Microsoft Entra ID domain. The option to continue without matching all UPN suffixes to verified domains was selected.

Screenshot: [02 — UPN suffix check](../Screenshots/Entra-Connect/02-upn-suffix-check.webp).

This is a configuration caveat, not a recommended method to resolve UPN mismatches. See [07 — UPN and Sign-in Considerations](07-UPN-and-Sign-in-Considerations.md).

### Ready to configure

The wizard summary showed:

- Configure Microsoft Entra ID Connector
- Configure the `alptech.local` connector
- Enable Password Hash Synchronization
- Enable Auto Upgrade
- Configure synchronization services on the computer
- Start the synchronization process when configuration completes

Screenshot: [03 — Ready to configure](../Screenshots/Entra-Connect/03-ready-to-configure.webp).

The operator confirms that configuration completed, PHS remained enabled, and users were able to sign in using their AD password.

## Configuration information still needed

The evidence does not show the product version, selected OU scope, detailed authentication choice, scheduler settings, staging-mode status, or connector-specific rules. Capture these from the actual lab rather than inferring them from the wizard summary.
