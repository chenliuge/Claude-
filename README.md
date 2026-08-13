# Claude configuration backup

This repository contains the portable, non-runtime portion of the local Claude Code setup.

Included:

- custom agents
- skills (dereferenced so the backup is portable)
- hooks
- scheduled tasks
- non-secret settings and launch configuration
- plugin installation metadata

Intentionally excluded:

- authentication tokens, cookies and device identifiers
- chat history, project transcripts and session state
- caches, logs, backups and shell snapshots
- Claude Desktop runtime data

Machine-specific home-directory paths are stored as `$HOME` where possible.
