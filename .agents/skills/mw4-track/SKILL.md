---
name: mw4-track
description: Track the user's Modern Warfare 4 progress across DMZ and multiplayer. Updates the dmzhub.gg trackers (story missions, DMZ orders, weapon manuals, upgrades, loot, 3D printer recipes, camos) in their logged-in Brave browser, and keeps MP camo, weapon level, rank and challenge progress in a local file. Use for /mw4-track, "update my MW4 tracker", "log my camos", "I finished order X", or when the user shares Call of Duty progress screenshots.
---

# MW4 track

Run only when the user asks. Every change to dmzhub.gg needs their approval first.

This skill's files live in `%USERPROFILE%\.agents\skills\mw4-track\`. Resolve `scripts/` and `references/` from there, not from where this file was loaded.

## Paths

- Inbox: `%USERPROFILE%\OneDrive\Pictures\MW4-Tracker\`. Screenshots wait here until processed.
- Processed: `MW4-Tracker\done\`.
- Local progress: `MW4-Tracker\progress.json`. The schema is in [references/progress-schema.md](references/progress-schema.md).
- Site notes: [references/site-map.md](references/site-map.md). Read it before you open the site, and update it whenever the site's layout differs from what it says.

## Steps

1. **Collect evidence.** Run `powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.agents\skills\mw4-track\scripts\inbox.ps1"`. It prints the full path of every image in the inbox. Read each image. Add any screenshots attached in chat and any progress the user typed.
2. **Extract claims.** For each item, record the tracker, the exact item name as the game shows it, its state (complete, or partial such as `32/50`), and your confidence. Mark a claim unsure when the text is cut off, blurry, or matches more than one item. Record every item visible in every screenshot, across every class tab, not just the selected one with a detail panel. A camo grid shows each weapon's next-camo tile; log what that tile tells you (see "Reading the game's camo screen" in the site map) at the confidence it supports, and never drop a weapon because its count isn't shown. For the 3D printer, record every recipe in all four categories (Bank, Items, Weapon, Ingredient): its name, whether it is unlocked or collected, and each ingredient's have/need count.
3. **Open the site.** Use the Claude in Chrome tools in the user's Brave browser and go to `https://dmzhub.gg`. If the tools are missing or not connected, stop and tell the user to run `/chrome`. If the site shows a sign-in button and not their account, stop and ask the user to sign in themselves. Never type, read, or store their credentials.
4. **Read the current state.** Open each tracker that the claims touch and read what is marked there.
5. **Build the plan.** Sort every claim into one group:
   - **Mark**: complete in the game and not marked on the site.
   - **Already done**: marked on the site already. Make no change.
   - **Conflict**: marked on the site but incomplete in the game. Never unmark these. List them for the user, and unmark one only when the user names it explicitly.
   - **Unsure**: low confidence, or no matching site item. Show the screenshot file and what you read.
   - **Local**: partial camo counts, weapon levels, rank, prestige, MP challenges, and 3D printer ingredient have/need counts. They go to `progress.json`, unless the site has a field for them.
6. **Ask.** Show the plan as one table, with tracker, item, change, and source (a file name or "chat"). Wait for approval. The user may approve only some rows.
7. **Apply.** Mark only the approved rows. Then reload each tracker you changed and check that the items stay marked and that the totals on the dashboard (for example `DMZ Orders 43 / 72`) went up by the right amount. Report any row that did not stick.
8. **Save local progress.** Merge the Local rows into `progress.json`. Overwrite counts only with newer values, and add a `history` entry dated today with each change.
9. **Archive.** Move every screenshot you read into `done\` once its claims are extracted, even before they are applied. Save any rows still waiting on approval, plus every Unsure and Conflict row, under `pending` in `progress.json` with their source file, and read `pending` back in at step 2 of the next run.
10. **Report.** Give the new dashboard totals, the rows you changed, and anything still waiting on the user.

## Rules

- Change only what the user approved. Never touch other settings, the profile, or anything outside the trackers.
- Act like a person. Click one item at a time, and don't call the site's internal API directly.
- If a click opens something other than a checkbox or progress control, stop and ask the user.
