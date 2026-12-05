# Conditional draft | Missing protected Core registration on Windows

Draft for the official Codex App Bug template.

## What version of the Codex App are you using (From “About Codex” dialog)?
The About version was not recorded for the affected session.

## What subscription do you have?
For the owner to confirm before submission.

## What platform is your computer?
Windows 11.

## What issue are you seeing?
Before the update, the owner saw the setup notice and a local command failed before the shell started. The running service's readable 64-bit registry key lacked the protected Core registration. After a restart with an update and a change of workspace profile, the key still lacked that registration. One command ran successfully, with evidence supporting MXC for that command. The owner no longer saw the notice. Isolation was not tested.

## What steps can reproduce the bug?
In a supported isolated equivalent environment, inspect runtime activation after AppX update, observe setup banner and test a harmless local command using the configured sandbox. Capture the request and completion code; avoid retrying on the affected production profile.

## What is the expected behavior?
Setup readiness matches the active runtime, and a standard user can run commands under the configured sandbox. Any error identifies the stage and approved recovery.

## Additional information
Hold in favor of #63716 unless evidence identifies a distinct provisioning failure. A separate service event records an access denial while restoring the package-uninstall listener. The operation that left the protected registration absent remains unknown.

Public evidence repository: <PUBLIC_DIAGNOSTIC_REPOSITORY_URL>
Evidence commit permalink: <PUBLIC_EVIDENCE_COMMIT_PERMALINK>
