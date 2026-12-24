---
name: status
description: Show whether this project is shared, with whom, and whether syncing works.
argument-hint: ""
disable-model-invocation: true
allowed-tools: Bash(sh *session-share.sh" *)
---

!`sh "${CLAUDE_PLUGIN_ROOT}/session-share.sh" status 2>&1 || true`

Relay that status to the user briefly.
