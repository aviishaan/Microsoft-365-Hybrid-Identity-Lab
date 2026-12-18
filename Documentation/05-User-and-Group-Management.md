# 05 — User and Group Management

## User overview

The captured Microsoft Entra admin center view shows **17 users found**. The visible user rows show **On-premises sync = Yes**.

Screenshot: [Synchronized users overview](../Screenshots/Entra-ID/05-synchronized-users-overview.webp).

The screenshot is a point-in-time view. It does not establish that all 17 users were created by this lab, nor does it document the full user attribute mapping.

A separate captured view shows one user with **On-premises sync = No**. This is retained as a cloud-user baseline example, not as evidence of a synchronized account.

Screenshot: [Cloud user baseline](../Screenshots/Entra-ID/04-cloud-user-baseline.webp).

## Group overview

The captured Entra ID group list shows **18 groups found**.

Screenshot: [Groups overview](../Screenshots/Entra-ID/06-groups-overview.webp).

The list includes directory-related groups and a Microsoft 365 group. The screenshot does not show the source-of-authority or synchronization status for each group. Therefore, this project does not claim that all 18 groups are synchronized from AD DS.

## Additional evidence to capture

- Open one synchronized test user and record the displayed source/on-premises attributes.
- Open one group known to be synchronized from AD DS and record its source and membership.
- Record group type and membership semantics (security vs Microsoft 365; assigned vs dynamic).
- Demonstrate a controlled on-premises user or group change and verify the corresponding cloud result.

Mask display names, UPNs, tenant labels, and object identifiers before committing screenshots.
