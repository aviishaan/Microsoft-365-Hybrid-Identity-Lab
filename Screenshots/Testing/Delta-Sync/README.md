# Delta Synchronization Test Evidence

The sanitized AD-side attribute change and connector run-history screenshots are stored in this folder.

| Screenshot | Evidence |
|---|---|
| [18 — AD Department change](18-ad-department-change.jpg) | AD DS PowerShell output showing Department changing from `Engineering` to `HR` |
| [19 — Connector operations and export errors](19-connector-operations-export-errors.jpg) | Synchronization Service Manager history with successful Delta Import / Delta Synchronization stages and two AD DS export `permission-issue` entries |

**Current assessment:** The run produced a mixed result. Do not describe it as a clean end-to-end synchronization.

**Next evidence:** Inspect each `permission-issue` detail and capture the Entra ID Department value after the AD-side change. Keep object names, service-account identifiers, distinguished names, and internal endpoints redacted.
