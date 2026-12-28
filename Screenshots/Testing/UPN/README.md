# UPN Test Evidence

The two sanitized screenshots for the non-routable UPN test are stored in this folder.

| Screenshot | Evidence |
|---|---|
| [08 — AD UPN source](08-ad-upn-source.jpg) | AD DS PowerShell output showing the source UPN suffix `.local` |
| [09 — Entra ID UPN result](09-cloud-upn-result.jpg) | Microsoft Entra ID user overview showing the cloud UPN with the tenant `.onmicrosoft.com` suffix |

**Finding:** The paired screenshots show the same sanitized test identity with different source and cloud UPN suffixes. See [Test T07](../../../../Documentation/08-Test-Plan-and-Results.md).
