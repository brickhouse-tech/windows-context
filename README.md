# windows-context

Agent skills and rules for a Windows machine. Everything lives under `.agents/`, in the layout that [sync-agents](https://github.com/brickhouse-tech/sync-agents) reads.

## Contents

| Path | What it is |
|---|---|
| `.agents/skills/mw4-track/` | Tracks Modern Warfare 4 progress (DMZ and multiplayer) from game screenshots, updates the trackers on dmzhub.gg through the Claude in Chrome extension, and keeps the rest in a local `progress.json`. |
| `.agents/rules/` | Rules for every agent (none yet). |
| `.agents/config` | sync-agents targets. |

See [.agents/skills/mw4-track/README.md](.agents/skills/mw4-track/README.md) for how the MW4 tracker works, with examples.
## Install

Requires Windows Developer Mode, because sync-agents links files with symlinks. The `~/.agents` link itself is a junction, which needs no admin rights.

1. Install sync-agents: `go install github.com/brickhouse-tech/sync-agents/v4@latest`
2. Clone this repo, then make `~/.agents` a link to its `.agents` folder:

   ```
   git clone https://github.com/brickhouse-tech/windows-context.git %USERPROFILE%\code\windows-context
   mklink /J %USERPROFILE%\.agents %USERPROFILE%\code\windows-context\.agents
   ```

3. Sync to Claude Code: `sync-agents global sync --targets claude`

sync-agents links only each skill's `SKILL.md` into `~/.claude/skills/`, so skills here refer to their other files by their full `~/.agents` path.
