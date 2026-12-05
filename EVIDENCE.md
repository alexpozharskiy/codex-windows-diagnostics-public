# Incident evidence and limits

## INC-001 · Desktop sign-in

The owner twice observed `persist_failed` with Windows error 1307 after completing authorization in an external browser. The command-line client (CLI) recorded a successful exchange of its own. The owner reported regaining Desktop access after signing out and back in through the CLI. The app-server's login requests carry no confirmed link to the failed Desktop transaction.

Error 1307 indicates an ownership-validation error. The evidence does not identify the Windows call, storage backend, object or process that failed. A trace identifying the save operation and whether it created or replaced a credential would help distinguish the candidate causes.

## INC-002 · Protected Core registration and command startup

Before the update, the service was running, the protected registration was absent from its readable 64-bit registry key, and a local command failed with Windows error 5 before its shell started. A separate service event reported access denied while restoring the package-uninstall listener. The record does not identify a failed write to the registry.

After a restart with an update, the protected registration was still absent. A local command succeeded under a changed workspace permission profile. Its low-integrity Windows AppContainer token and the MXC launch and exit records bracketing the command support MXC as the sandbox mechanism for that command with high confidence. The records lack a shared command identifier. The effect of the restart, update and profile change cannot be separated. Filesystem and network isolation remain untested.

## INC-003 · Setup notice

The owner saw a persistent setup notice before the update and could find no ordinary way to dismiss it. After the update, the owner reported that the notice was absent. The protected registration was absent at both observations. The expected dismissal behavior and the transition that cleared the notice remain unknown.

## INC-004 · Integrated browser

The owner reported that the integrated browser initially failed to start. The retained evidence does not identify the failed browser operation or link it to the command startup denial. A later check opened one neutral page, read its contents, listed its tab and confirmed the tab closed. This establishes browser functionality for that page in the later profile. The original cause remains open. The external browser used for sign-in was a separate component.

## Test coverage

The historical investigation recorded 22 checks. Ten passed, two failed, four were blocked by missing evidence or access, and six were not run. The two failures concerned protected registration and pre-shell command startup. The later successful command and browser checks were scoped follow-ups. They do not establish a durable fix.
