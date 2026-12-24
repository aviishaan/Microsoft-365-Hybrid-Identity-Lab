# 05 — User and Group Management

## User overview

An earlier Microsoft Entra admin center view showed **17 users found**. The visible user rows showed **On-premises sync = Yes**.

Screenshot: [Earlier synchronized-users overview](../Screenshots/Entra-ID/05-synchronized-users-overview.jpg).

A separate captured view showed one user with **On-premises sync = No**. This is retained as a cloud-user baseline example, not as evidence of a synchronized account.

Screenshot: [Cloud user baseline](../Screenshots/Entra-ID/04-cloud-user-baseline.jpg).

## Additional user provisioning evidence

A later AD DS screenshot shows a user creation summary in an Engineering OU with a source UPN ending in `.local`. A later Microsoft 365 user list shows a corresponding display-name entry and sign-in name using the tenant `.onmicrosoft.com` suffix.

This is evidence that the user appears in the cloud directory, but the Microsoft 365 list screenshot does not show the **On-premises sync** source column for that specific user. Capture the user's Entra ID properties with the on-premises sync status to close this evidence gap.

See [Testing evidence](../Screenshots/Testing/README.md).

## Group overview

An earlier Entra ID group list showed **18 groups found**. A later view showed **19 groups found** and displayed a group named `finance`.

The AD DS group creation dialog showed `finance` configured as a **Global** **Security** group. The later Entra ID list shows a group with that name, but it does not display the source-of-authority for that particular group. Therefore, the new `finance` group's source is not yet confirmed.

## Evidence of an AD-sourced group

A user's Entra ID **Groups** view showed:

- `GG-Engineering`
- Group type: **Security**
- Membership type: **Assigned**
- Source: **Windows Server AD**

This is direct evidence that the displayed group is sourced from on-premises Active Directory. It does not by itself prove that a new group-membership change was synchronized during this test.

## Additional evidence to capture

- Open the newly created `finance` group and verify its source/on-premises details.
- Open a synchronized test user and record **On-premises sync = Yes**.
- Demonstrate a controlled group-membership change and verify it in Entra ID.
- Record group type and membership semantics (security vs Microsoft 365; assigned vs dynamic).

Mask display names, UPNs, tenant labels, object identifiers, and email addresses before committing screenshots.
