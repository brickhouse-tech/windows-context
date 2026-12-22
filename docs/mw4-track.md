# mw4-track

`mw4-track` keeps a player's Modern Warfare 4 progress up to date. It reads progress from game screenshots or chat. It marks what it can on the [dmzhub.gg](https://dmzhub.gg) trackers, and keeps everything else in a local file.

The skill's own instructions are in [`.agents/skills/mw4-track/SKILL.md`](../.agents/skills/mw4-track/SKILL.md). This page explains how it works and shows examples.

## Requirements

- Claude Code, started with `claude --chrome`, or with Chrome turned on through `/chrome`.
- The [Claude extension](https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn) in Brave or another Chromium browser, signed in.
- A dmzhub.gg account, signed in to in that browser. The skill never types or reads passwords. If the site is signed out, the skill stops and asks you to sign in.
- This repo installed as described in the [README](../README.md).

dmzhub.gg blocks scripted requests with HTTP 403, so the skill works only through your real browser session.

## How a run works

```mermaid
flowchart TD
    A["/mw4-track"] --> B["Collect evidence<br/>inbox screenshots, chat, pending rows"]
    B --> C["Extract claims<br/>item, state, confidence"]
    C --> D["Archive screenshots to done\\<br/>unapplied rows saved as pending"]
    D --> E["Open dmzhub.gg in the browser<br/>read what is already marked"]
    E --> F["Build the plan<br/>Mark, Already done, Conflict, Unsure, Local"]
    F --> G{"You approve rows"}
    G -- approved --> H["Mark on dmzhub.gg<br/>reload and check totals"]
    G -- not approved --> P["Stay in pending"]
    H --> I["Save local rows and history<br/>to progress.json"]
    P --> I
    I --> J["Report totals and open items"]
```

1. **Collect evidence.** The skill lists the images in the inbox folder with `scripts/inbox.ps1`. It also uses screenshots pasted in chat, anything you type, and rows left in `pending` from earlier runs.
2. **Extract claims.** For each fact, it records the tracker, the item name as the game shows it, the state (complete, or a count such as `32/50`) and a confidence level.
3. **Archive.** Read screenshots move to `done\`. Rows not applied yet stay in `pending` in `progress.json`, so nothing is lost.
4. **Read the site.** It opens each tracker the claims touch and reads what is already marked.
5. **Build the plan.** It sorts every claim into one group:

   | Group | Meaning | What happens |
   |---|---|---|
   | Mark | Done in game, not marked on the site | Proposed for approval |
   | Already done | Marked on the site already | Nothing |
   | Conflict | Marked on the site, not done in game | Listed only. The skill never unmarks unless you name the item. |
   | Unsure | Low confidence, or no matching site item | Listed with the screenshot it came from |
   | Local | Something the site can't store | Saved to `progress.json` |

6. **Ask.** It shows the plan as one table and waits. You can approve all rows or only some.
7. **Apply and verify.** It marks the approved rows, reloads the page, and checks that the counts went up by the expected amount.
8. **Save and report.** It writes local rows and a dated history entry to `progress.json`, then reports totals and anything still open.

## Files

| Path | Purpose |
|---|---|
| `.agents/skills/mw4-track/SKILL.md` | The steps and rules the agent follows |
| `.agents/skills/mw4-track/scripts/inbox.ps1` | Lists screenshots waiting in the inbox |
| `.agents/skills/mw4-track/references/site-map.md` | What the skill has learned about dmzhub.gg pages, buttons and quirks. Updated whenever the site differs. |
| `.agents/skills/mw4-track/references/progress-schema.md` | The shape of `progress.json` |
| `%USERPROFILE%\OneDrive\Pictures\MW4-Tracker\` | Inbox for new screenshots (local, not in this repo) |
| `MW4-Tracker\done\` | Screenshots already read |
| `MW4-Tracker\progress.json` | Local progress, pending rows and history (local, not in this repo) |

Your progress and screenshots never enter this repo.

## What it tracks

| Progress | Where it goes |
|---|---|
| Camos per weapon (Military, specials, Gold, Platinum, Harmonic Break) | dmzhub.gg Camo Tracker |
| DMZ Orders and their objectives | dmzhub.gg DMZ Orders |
| Story missions, weapon manuals, upgrades, loot, 3D printer recipes | dmzhub.gg (page notes still being filled in) |
| Partial camo counts such as `2/100` | `progress.json` |
| Weapon levels and prestige | `progress.json` |
| Player level, calling card masteries, challenges | `progress.json` |
| Event items, such as X01 resupply ingredients | `progress.json` |

## Taking useful screenshots

Press **Win + Shift + S**, capture the game screen, and save the image into `MW4-Tracker`. These screens give the most:

- **Camo Challenges with a weapon selected.** The detail panel shows `N/15 CAMOS COLLECTED` and the camo in progress with its count. This is the most reliable camo evidence.
- **Camo Challenges class tab.** Each tile shows the camo the weapon is working on. A padlock on the tile means Gold is done.
- **DMZ Orders.** Each objective shows a check mark and a count such as `2/3`.
- **Gunsmith weapon list.** Shows weapon levels and prestige.
- **Calling Cards.** Shows mastery counts.

### How camo screens are read

The game counts 15 camos per weapon: Military 1–8, three weapon-specific specials, Gold, Platinum, Harmonic Break and Divergence. The site tracks the first 14.

| Game shows | Meaning | Marked on the site |
|---|---|---|
| `12/15 collected` | Done through Gold | Military 1–8, the 3 specials, Gold |
| `11/15`, Gold in progress | Done through the specials | Military 1–8, the 3 specials |
| `10/15`, one special in progress | Two specials done | Military 1–8 and the two other specials |
| `8/15`, a special in progress | Military done | Military 1–8 |
| Padlock on the class tile | Gold done | Same as `12/15` |

On the site, marking a camo also marks every camo below it. So the skill clicks once per weapon, for example Gold for "done through Gold", and then checks that the card shows the expected `N/14`.

## Examples

### Run on new screenshots

```text
> /mw4-track
```

The skill reads the inbox, checks the site, and replies with a plan:

| Tracker | Item | Change | Source |
|---|---|---|---|
| DMZ Orders, page 20 | Ears Everywhere | Complete order (3/3 objectives) | Screenshot 225556 |
| DMZ Orders, page 20 | Massive Damage | Check 2 of 3 objectives; DDOS is 2/3, so leave it | Screenshot 225556 |
| Camo / AR | HAN 86 | Mark through Gold | Screenshot 182754 (12/15) |
| Camo / Shotgun | REZI 12 | Military 1–8, Struck Oil, Brushstroke | Screenshot 182813 (10/15) |
| Local | REZI 12 White Pine | 2/100 | Screenshot 182813 |

```text
> go ahead
```

It marks the rows, then reports what changed:

```text
DMZ Orders 42/72 -> 44/72. Camo Tracker Gold 0/33 -> 3/33.
Local rows saved to progress.json. Nothing pending.
```

### Tell it in chat

```text
> /mw4-track finished The Vault and got gold on the M4
```

With no screenshot, the claims come from your message. They still go through the plan and approval.

### Approve only some rows

```text
> do the orders, skip the camos for now
```

The skipped rows stay in `pending` and come back in the next run's plan.

### A conflict

The site marks Patriot XMR Gold, but a new screenshot shows Gold in progress. The skill lists it as a Conflict and changes nothing. To unmark it, name it:

```text
> unmark Gold on the Patriot XMR
```

### What progress.json looks like

```json
{
  "camos": {
    "REZI 12": {
      "collected": "10/15",
      "White Pine": { "done": false, "progress": "2/100", "challenge": "Get 100 Enemy Kills while Jumping" }
    }
  },
  "weaponLevels": { "MAR-9": { "level": 72, "max": 72, "note": "prestige available" } },
  "pending": [
    { "tracker": "Camo / AR", "item": "AXION", "change": "mark Military 1-8", "confidence": "high", "source": "Screenshot 230706.png" }
  ],
  "history": [
    { "date": "2026-12-22", "source": "Screenshot 225556.png", "change": "dmzhub: Ears Everywhere and The Vault completed. DMZ Orders 42/72 -> 44/72" }
  ]
}
```

## Troubleshooting

| Symptom | Cause and fix |
|---|---|
| "Claude in Chrome tools are not connected" | Restart with `claude --chrome`, or run `/chrome`, then make sure the extension is signed in. |
| The site shows a sign-in button | Sign in to dmzhub.gg yourself, then run the skill again. |
| `/mw4-track` is not listed | Run `sync-agents global sync --targets claude`. Symlinks need Windows Developer Mode. |
| Marks look missing right after a reload | The site loads progress a few seconds after the page. The skill waits before reading. |
| A weapon is listed as Unsure | The screenshot didn't show its detail panel. Take one with that weapon selected. |
