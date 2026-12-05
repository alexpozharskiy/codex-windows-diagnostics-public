# Draft comment for #63716

Before the update I saw a setup notice. A local command failed with Windows error 5 before its shell started. The sandbox log reported missing or outdated protected Core registration. The service was running, and the readable 64-bit service registry key had no `RegisteredCore` child.

After a restart with an update, I no longer saw the notice. The protected registration was still absent. The workspace permission profile also changed. A command ran successfully, and its Windows AppContainer token and surrounding launch records support MXC for that command. The service recorded error 5 while restoring its package-uninstall listener. Those events do not identify a failed write to the registry.

When is protected Core registration expected on the MXC path? Which supported trace would show whether provisioning was requested and how it ended?

Public evidence repository: <PUBLIC_DIAGNOSTIC_REPOSITORY_URL>
Evidence commit permalink: <PUBLIC_EVIDENCE_COMMIT_PERMALINK>
