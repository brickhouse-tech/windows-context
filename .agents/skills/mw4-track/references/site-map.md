# dmzhub.gg site map

Last checked: 2026-12-22, signed in, in Brave through Claude in Chrome.

## General

- Scripted requests get HTTP 403 from Cloudflare. Use only the user's Brave session.
- Signed in shows `Account menu: <name>` at the top right. Progress is saved to the account.
- The dashboard's "Your Trackers" panel shows totals: Story Missions, DMZ Orders, Weapon Manuals, Upgrades. Use it to check that changes stuck.
- `get_page_text` returns almost nothing on tracker pages. Use `find` or `read_page` with `filter: interactive`; buttons have clear labels.
- Progress loads a few seconds after the page. Wait about 4 seconds before reading marks, or a fresh load looks unmarked.
- Click checkboxes and camo tiles by coordinate after a screenshot. Clicking an objective's text label does nothing.

## Camo Tracker

- URL: `/camo-tracker/mw4mpdmz` (Modern Warfare 4, Multiplayer & DMZ). Mastery camo: Divergence.
- Header cards show progress: Gold (11 Military & Special camos), Platinum (Gold on every weapon in its class), Harmonic Break (Platinum on 33 weapons), Divergence.
- Class filters: All, AR, SMG, SHOTGUN, LMG, RIFLE, SNIPER, Pistol, Launcher, MELEE.
- Each weapon card has 14 buttons labelled `Mark <camo> as completed`, in order: Military 1-8, three weapon-specific specials, Gold, Platinum, Harmonic Break. Button labels do not name the weapon, so find the card first (`Add <WEAPON> to favourites`) and use the buttons after it.
- Type the weapon name in "Search weapons" to show only its card. The card's top row is Military 1-8 and its bottom row is the three specials, a gap, then Gold, Platinum and Harmonic Break. The card header shows `N/14` once marks load.
- Marking a camo marks every camo below it, so use one click per weapon: Gold for "through Gold", the highest Military for a partial Military run. Use refs from `find` (`Mark <camo> as completed`), not coordinates. Then check the card header shows the expected `N/14`. Gold cascades through the specials too (TYPE 73 went 0 to 12/14 from one Gold click). Specials may not cascade into each other; when only some specials are done, click each one.
- Partial progress: not stored. Partial counts go to `progress.json`.

## Reading the game's camo screen

- "N/15 CAMOS COLLECTED" counts the same ladder plus Divergence: 8 Military + 3 specials + Gold + Platinum + Harmonic Break + Divergence. 12/15 means everything through Gold.
- The detail panel names the next locked camo and its challenge with a count, such as `2/100`.
- Only the selected weapon has a detail panel. Every other weapon card's tile shows its next locked camo: the dark Platinum tile with a padlock means through Gold (12/15); a gold swatch means Gold is next (all specials done, 11/15); a Military pattern or special pattern means that camo is next. Military Camo 1 is the blurry brown hex pattern (seen on PM-40 ANVIL, 2026-12-30), so a weapon showing it is at 0/15. It is not yet confirmed whether Military 2-8 patterns are shared across weapons, so for those, log the tile and ask for a screenshot with that weapon selected.

## DMZ Orders

- URL: `/orders` lists pages with "N / 3 Orders completed". A page is `/orders/pages/<n>`, matching the game's "PG <n>". Its "Complete Page" button marks all three orders at once; use it only when all three are done.
- Order page: `/orders/<slug>`, for example `/orders/ears-everywhere`. It has a "Complete order" button and one checkbox per objective, labelled `Objective done: <text>`. Partial progress inside one objective (such as 2/3) is not stored, so leave that box unchecked.

## To fill in

| Tracker | URL | Mark control | Partial progress |
|---|---|---|---|
| Story Missions | /missions | ? | ? |
| Weapon Manuals | ? | ? | ? |
| Upgrades | ? | ? | ? |
| Loot Tracker | /loot-tracker | ? | ? |
| Recipe Collection | /3d-printer | ? | ? (game has four categories: Bank, Items, Weapon, Ingredient; check whether the site splits them the same way) |
