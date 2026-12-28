# Delta Synchronization Test Evidence

Upload sanitized screenshots for the source attribute change and the connector run history here.

| Expected filename | Evidence |
|---|---|
| `18-ad-department-change.jpg` | AD DS PowerShell output showing the test user's Department changing from `Engineering` to `HR`. Mask the user's name. |
| `19-connector-operations-export-errors.jpg` | Synchronization Service Manager Operations view. Mask connector/service account identifiers, distinguished names, server endpoints, and other internal identifiers while keeping operation names, statuses, and error categories readable. |

The recorded run showed successful Delta Import and Delta Synchronization stages, but the AD DS Export ended with `completed-export-errors` and two `permission-issue` entries. Do not remove or conceal the error status; it is important troubleshooting evidence.

Additional evidence still needed: a sanitized Entra ID user-properties view confirming that the Department value became `HR`.
