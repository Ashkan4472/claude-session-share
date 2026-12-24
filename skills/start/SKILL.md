---
name: start
description: Share this Claude session, including its history so far, with your team through a git repo.
argument-hint: "[git-url, default: this project's origin]"
disable-model-invocation: true
allowed-tools: Bash(sh *session-share.sh" *)
---

!`sh "${CLAUDE_PLUGIN_ROOT}/session-share.sh" start "${CLAUDE_SESSION_ID}" "$ARGUMENTS" 2>&1 || true`

Tell the user in a few lines whether sharing started, who can read it, and the exact command teammates should run. If it failed, say why.
