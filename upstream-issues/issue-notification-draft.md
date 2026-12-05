# Conditional draft | Windows setup notice before and after an update

Draft for the official Codex App Bug template.

## What version of the Codex App are you using (From “About Codex” dialog)?
The About version was not recorded for the affected session.

## What subscription do you have?
For the owner to confirm before submission.

## What platform is your computer?
Windows 11.

## What issue are you seeing?
Before the update, the owner saw “Setup stopped” after recovering Desktop access and could find no ordinary way to dismiss the notice. After a restart with an update, the owner reported that the notice had disappeared. Protected Core registration was absent in both observations. The workspace profile also changed. The intended dismissal behavior and the event that cleared the notice remain unknown.

## What steps can reproduce the bug?
On a test profile with a known failed setup state, open the UI and document available keyboard/accessibility and pointer controls. Separately verify whether the banner clears when a supported setup completes.

## What is the expected behavior?
The notice should accurately describe setup status and available safe actions while unready and should reconcile with readiness after recovery. If designed to be dismissible, its control must work.

## Additional information
Hold until tested. It may be an intentional blocking notice. This issue concerns the UI lifecycle and actionable feedback, even if a separate setup defect triggers it.

Public evidence repository: <PUBLIC_DIAGNOSTIC_REPOSITORY_URL>
Evidence commit permalink: <PUBLIC_EVIDENCE_COMMIT_PERMALINK>
