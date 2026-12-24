---
name: join
description: Join a Claude session a teammate is sharing and load its turns and memory.
argument-hint: "[git-url, default: this project's origin]"
disable-model-invocation: true
allowed-tools: Bash(sh *session-share.sh" *)
---

!`sh "${CLAUDE_PLUGIN_ROOT}/session-share.sh" join "${CLAUDE_SESSION_ID}" "$ARGUMENTS" 2>&1 || true`

Tell the user in a few lines whether they joined, and summarise where the team currently is. If it failed, say why. Do not start any work yet.
