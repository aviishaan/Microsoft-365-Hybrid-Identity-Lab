# Group Provisioning Test Evidence

The sanitized AD DS group creation and Entra ID group screenshots are stored in this folder.

| Screenshot | Evidence |
|---|---|
| [15 — AD security group creation](15-ad-security-group-creation.jpg) | AD DS dialog showing the `finance` group configured as Global / Security |
| [16 — Entra ID group list](16-entra-group-list.jpg) | Entra ID group list showing `finance` |
| [17 — AD-sourced group](17-synchronized-group-source.jpg) | Entra ID group membership view showing `GG-Engineering` source as Windows Server AD |

**Current assessment:** An AD-sourced group is confirmed. The cloud source of the newly created `finance` group is not shown in the current evidence.

**Next evidence:** Open `finance` in Entra ID and capture its source/on-premises details.
