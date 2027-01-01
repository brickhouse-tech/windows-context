# progress.json

Create the file with this shape if it is missing. Use weapon and camo names exactly as the game shows them.

```json
{
  "updated": "2026-12-21",
  "camos": {
    "M4": { "Gold": { "done": false, "progress": "32/50", "challenge": "Headshot kills" } }
  },
  "weaponLevels": { "M4": { "level": 27, "max": 35 } },
  "mp": {
    "rank": { "level": 55, "prestige": 1 },
    "challenges": { "Daily: 10 kills with SMGs": { "done": false, "progress": "6/10" } }
  },
  "dmz": {
    "printer": {
      "Bank":       { "<recipe>": { "unlocked": true, "collected": false, "ingredients": ["1/6", "21/8", "4/10"] } },
      "Items":      {},
      "Weapon":     {},
      "Ingredient": {}
    }
  },
  "pending": [
    { "tracker": "Camo / AR", "item": "M4", "change": "mark through Gold", "confidence": "medium", "source": "Shot_001.png" }
  ],
  "history": [
    { "date": "2026-12-21", "source": "Shot_001.png", "change": "M4 Gold 20/50 -> 32/50" }
  ]
}
```

A camo with `"done": true` that the site also tracks goes to dmzhub.gg as well.
