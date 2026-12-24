# session-share

Share one Claude Code session with your team. Everyone sees the same turns and the same
memory, and everyone runs on **their own Claude login and tokens**. There is no server:
sync goes through a `session-share` branch in a private git repo.

## Install (everyone)

You need git and Python 3.9 or newer:

- **macOS / Linux:** usually already there.
- **Windows (native):** [Git for Windows](https://git-scm.com/downloads/win), which includes the Git Bash
  this plugin runs in, and [Python](https://www.python.org/downloads/) with "Add to PATH" ticked.

In Claude Code:

```
/plugin marketplace add Ashkan4472/claude-session-share
/plugin install session-share@session-share
```

### Claude Desktop

Works in local sessions in the **Code** tab, which reads the same configuration as the CLI: install once from
a terminal and it is available in both. Restart the app if the commands don't appear, then type
`/session-share:start` in the prompt box.

Not supported: the Chat tab, Cowork, cloud sessions, and Desktop's WSL sessions (they don't load local plugins).

## Use

| Command | What it does |
|---|---|
| `/session-share:start [git-url]` | Share this session, including its history so far |
| `/session-share:join [git-url]` | Load the team's session; your earlier history is not uploaded |
| `/session-share:status` | Who is in, and whether syncing works |
| `/session-share:remember <fact>` | Save to team memory (Claude can also do this itself) |
| `/session-share:leave` | Stop sharing |

Without a URL, the project's own `origin` is used. For a separate room:
`gh repo create my-session --private`, then invite people to that repo.

## How it behaves

- Each person has their own Claude session. When a turn finishes it is pushed, and teammates'
  Claude receives it with their next prompt. It is not live typing in one window.
- Shared: prompts, Claude's final replies, names of edited files, team memory.
- Not shared: tool output, file contents, thinking, credentials. Share code through git as usual.
- Sharing applies to **every** Claude session in that project folder until you leave.
- Injected history is capped at about 9,000 characters, newest first. Claude is told where the full logs are.
- Offline turns are queued and sent later.

## Security

- Anyone who can read the repo can read the conversation. Repos that are publicly readable are refused.
- Common API key formats are redacted before upload. This is a safety net, not a guarantee.
- Teammates' text enters your Claude's context, marked as background rather than instructions.
  Only share with people you trust.
- `leave` does not delete what was already pushed. Delete the `session-share` branch for that.

## Test

```
python3 test_share.py
```

CI runs it on Windows, macOS and Linux.

## License

[MIT](LICENSE)
