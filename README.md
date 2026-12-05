# Codex Desktop on Windows

This independent report describes recurring sign-in failures and incomplete protected Core registration on one Windows installation. Desktop access returned after a command-line sign-in. Later, a local command and an integrated browser page worked while the protected registration was still absent.

[Incident evidence and limits](EVIDENCE.md)

## Draft reports

| Subject | Draft and intended use |
|---|---|
| Desktop sign-in | [Comment on issue #61093](upstream-issues/comment-auth-61093.md). [Separate issue draft](upstream-issues/issue-auth-draft.md) if a distinct storage failure is established. |
| Protected Core registration | [Comment on issue #63716](upstream-issues/comment-windows-setup-63716.md). [Separate issue draft](upstream-issues/issue-windows-setup-draft.md) if evidence identifies a different provisioning defect. |
| Setup notice | [Conditional notice report](upstream-issues/issue-notification-draft.md). Expected dismissal behavior still needs confirmation. |

The drafts are unsent. Their evidence-link placeholders are reserved for a future approved public reference.

## File inventory

The [allowlist](security/approved-files.txt) enumerates this snapshot. From its root, run the [PowerShell scanner](security/Scan-ApprovedFiles.ps1) with `./security/Scan-ApprovedFiles.ps1`. It checks the listed files for common credential and identifier patterns. Compare the directory listing with the allowlist to detect extra files.
