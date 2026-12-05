# Conditional draft | Windows credential persistence fails with 1307

Draft for the official Codex App Bug template.

## What version of the Codex App are you using (From “About Codex” dialog)?
The About version was not recorded for the affected session.

## What subscription do you have?
For the owner to confirm before submission.

## What platform is your computer?
Windows 11.

## What issue are you seeing?
On two occasions the owner completed authorization in an external browser and then saw `persist_failed` with Windows error 1307 in Desktop.

## What steps can reproduce the bug?
In the reported sequence, the owner started sign-in from Desktop and completed browser authorization before Desktop displayed the error. A controlled reproduction is unavailable. An isolated test comparing initial creation with replacement of an existing credential would help distinguish the storage paths.

## What is the expected behavior?
Desktop should reliably persist local credentials with a safe failure outcome that preserves existing access.

## Additional information
Hold this draft. #61093 and #65349 have the exact signature. File a new issue only if vendor trace or isolated reproduction identifies a materially distinct operation or regression. Historical CLI relogin restored access, and shell logs show a successful exchange.

Public evidence repository: <PUBLIC_DIAGNOSTIC_REPOSITORY_URL>
Evidence commit permalink: <PUBLIC_EVIDENCE_COMMIT_PERMALINK>
