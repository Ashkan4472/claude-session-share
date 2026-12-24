---
name: remember
description: Save a fact, decision or convention to the team's shared session memory. Use when the user asks to remember something for the team, or when a lasting project decision is made in a project where session-share is active.
argument-hint: "<fact>"
disable-model-invocation: false
allowed-tools: Bash(sh *session-share.sh" *)
---

Save one self-contained sentence per fact by passing it on stdin. Never save secrets. The quoted heredoc keeps the shell from interpreting the text:

```
sh "${CLAUDE_PLUGIN_ROOT}/session-share.sh" remember <<'FACT_EOF'
the fact
FACT_EOF
```

Fact to save (if empty, take it from the conversation): $ARGUMENTS
