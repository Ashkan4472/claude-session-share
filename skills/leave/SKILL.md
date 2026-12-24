---
name: leave
description: Stop sharing Claude sessions from this project.
argument-hint: ""
disable-model-invocation: true
allowed-tools: Bash(sh *session-share.sh" *)
---

!`sh "${CLAUDE_PLUGIN_ROOT}/session-share.sh" leave 2>&1 || true`

Relay that result to the user in one or two lines.
