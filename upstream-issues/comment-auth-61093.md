# Draft comment for #61093

On two occasions I completed authorization in an external browser and then saw `persist_failed` with Windows error 1307 in Codex Desktop. After signing out and back in through the command-line client (CLI), I could access Desktop again. The CLI log records its own successful exchange. The app-server recorded login requests, but the records do not identify the requesting client or the Desktop save that failed.

Which credential storage operation can return this error after browser authorization? What diagnostic fields would distinguish initial creation from replacement of an existing credential without collecting credential values?

Public evidence repository: <PUBLIC_DIAGNOSTIC_REPOSITORY_URL>
Evidence commit permalink: <PUBLIC_EVIDENCE_COMMIT_PERMALINK>
