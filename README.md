# windows-context

Agent skills and rules for a Windows machine, kept in the `~/.agents` layout that [sync-agents](https://github.com/brickhouse-tech/sync-agents) reads.

## Contents

| Path | What it is |
|---|---|
| `skills/mw4-track/` | Tracks Modern Warfare 4 progress (DMZ and multiplayer) from game screenshots, updates the trackers on dmzhub.gg through the Claude in Chrome extension, and keeps the rest in a local `progress.json`. |
| `rules/` | Rules for every agent (none yet). |
| `config` | sync-agents targets. |

## Install

Requires Windows Developer Mode, because sync-agents links files with symlinks.

1. Install sync-agents: `go install github.com/brickhouse-tech/sync-agents/v4@latest`
2. Clone this repo, then make `~/.agents` a link to it:

   ```
   git clone https://github.com/brickhouse-tech/windows-context.git %USERPROFILE%\code\windows-context
   mklink /D %USERPROFILE%\.agents %USERPROFILE%\code\windows-context
   ```

3. Sync to Claude Code: `sync-agents global sync --targets claude`

sync-agents links only each skill's `SKILL.md` into `~/.claude/skills/`, so skills here refer to their other files by their full `~/.agents` path.
