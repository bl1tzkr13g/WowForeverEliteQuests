# Forever Elite Quests

Standalone World of Warcraft: Forever addon. Browse outdoor elite quests by **objective Zone → Subzone → Quest**, with quest pickup information displayed separately.

## Install

Download the repository ZIP and place its addon files into `World of Warcraft/Interface/AddOns/ForeverEliteQuests/`. The folder must directly contain `ForeverEliteQuests.toc`, `Data.lua`, `Core.lua`, and `UI.lua`. Enable it at character selection, then type `/elite` or `/feq`.

## Current status (v0.1.0)

**Playable UI scaffold, 18 user-provided seed quest entries across four zones.** This is **not** a complete or verified level 1–60 quest catalog. Seed quest IDs are omitted until verified. Unverified quests cannot reliably show completion or quest-log status. Clicking a quest opens the world map and prints its pickup coordinates; Shift-click prints objective coordinates. The addon does not place map pins yet.

## Planned coverage

All outdoor elite quests level 1–60, including one-off elite encounters, custom Forever quests, and full quest chains. Each record should include quest ID, required level, quest level, objective zone/subzone, giver name and pickup coordinates, objective coordinates, prerequisites, and faction restrictions. Dungeon quests belong in the dungeon-specific browser.

## Sources and rights

The 18 initial entries are user-supplied and not independently verified. Candidate source: https://www.wowhead.com/forever/quests/type:1. Forever Guide reference project: https://github.com/prezus/ForeverGuide. The latter's bundled quest database has unresolved redistribution status; it is **not copied** into this repository. See https://github.com/prezus/ForeverGuide/blob/main/Data/README.md.

## Files

- `ForeverEliteQuests.toc` – addon manifest
- `Data.lua` – starter catalog and record extension function
- `Core.lua` – quest state and slash commands
- `UI.lua` – searchable three-column browser

No in-game client test has been completed.
