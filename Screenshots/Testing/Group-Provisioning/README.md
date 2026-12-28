# Group Provisioning Test Evidence

Upload sanitized screenshots for AD DS group creation and cloud-side validation here.

| Expected filename | Evidence |
|---|---|
| `15-ad-security-group-creation.jpg` | AD DS group creation dialog showing the group scope and type. |
| `16-entra-group-list.jpg` | Entra ID group list showing the resulting group. Mask Object IDs, tenant details, and unrelated group names where appropriate. |
| `17-synchronized-group-source.jpg` | Entra ID user/group membership view showing a group's source as **Windows Server AD**, or equivalent source-of-authority evidence. |

For a newly created test group, prefer opening that exact group in Entra ID and capturing its source/on-premises details. Evidence for a different AD-sourced group does not prove that the new group was synchronized.
