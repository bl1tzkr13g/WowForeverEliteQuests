# Forever Elite Quests

Standalone World of Warcraft: Forever addon. Browse outdoor elite quests by **objective Zone → Subzone → Quest**, with quest pickup information displayed separately.

## Install

Download the repository ZIP and place its addon files into `World of Warcraft/Interface/AddOns/ForeverEliteQuests/`. The folder must directly contain `ForeverEliteQuests.toc`, `Data.lua`, `Core.lua`, and `UI.lua`. Enable it at character selection, then type `/elite` or `/feq`.

## Current status (v0.1.0)

**37 outdoor zones in the browser, 18 user-provided seed entries plus 25 additional elite-target quest candidates from public Forever quest/NPC records.** This is **not** a complete or fully verified level 1–60 quest catalog. Empty zones explicitly show 'Awaiting verification'. The additional candidates were selected by elite-rank NPC kill objectives, not a comprehensive elite quest flag audit. Seed quest IDs are omitted until verified. Unverified quests cannot reliably show completion or quest-log status. Clicking a quest opens the world map and prints its pickup coordinates; Shift-click prints objective coordinates. The addon does not place map pins yet.

## Planned coverage

All outdoor elite quests level 1–60, including one-off elite encounters, custom Forever quests, and full quest chains. Each record should include quest ID, required level, quest level, objective zone/subzone, giver name and pickup coordinates, objective coordinates, prerequisites, and faction restrictions. Dungeon quests belong in the dungeon-specific browser.

## Sources and rights

The 18 initial entries are user-supplied and not independently verified. Candidate source: https://www.wowhead.com/forever/quests/type:1. Forever Guide reference project: https://github.com/prezus/ForeverGuide. The latter's bundled quest database has unresolved redistribution status; it is **not copied** into this repository. See https://github.com/prezus/ForeverGuide/blob/main/Data/README.md.

## Files

- `ForeverEliteQuests.toc` – addon manifest
- `Data.lua` – starter catalog and record extension function
- `ZoneCatalog.lua` – all 37 outdoor zones
- `Candidates.lua` – 25 additional quest-ID-backed elite NPC kill candidates
- `Core.lua` – quest state and slash commands
- `UI.lua` – searchable three-column browser

No in-game client test has been completed.

## Elite-only catalog build status (December 2026)

- **57** WoW Forever Wowhead *Type: Elite* listing entries matched to QuestDB IDs, spanning **24** objective-zone/category groups; loaded from `WowheadElite.lua`.
- **255** quest steps in the prerequisite graph, including normal quests required to reach listed Elite quests; loaded from `Chains.lua`.
- The addon deliberately excludes unconfirmed research candidates from the visible Elite list.
- Some coordinates and objective-zone assignments are inferred from the first target NPC spawn or the quest category; these are **not guaranteed objective coordinates**.
- This is **not a complete import of all 351 Wowhead Elite listing records**. The listing includes event, class, dungeon, and other quest categories; further source reconciliation is needed before calling the outdoor level 1–60 catalog complete.
- No in-game verification has been performed.

Sources: [WoW Forever Wowhead Elite quests](https://www.wowhead.com/forever/quests/type:1) and [ForeverGuide quest data](https://github.com/prezus/ForeverGuide).

## Full Elite ID audit (v0.1.3, December 23, 2026)

The [complete source reconciliation](ELITE_COVERAGE_AUDIT.md) compares all 351 unique Wowhead Forever Type: Elite IDs against actual TOC-loaded data. 123 missing outdoor IDs were added, 18 existing hidden IDs restored, and 270 of the listed IDs now pass the catalog visibility predicate before player-specific filters. All remaining IDs have a documented disposition in [the audit ledger](wowhead_elite_audit.json). This audit supersedes the earlier partial-index coverage counts above. Positions and availability remain provisional where indicated; no in-game tests have been completed.

Run `python3 tools/validate_database.py --lua lua5.4` for data-only runtime coverage checks.

## Hillsbrad follow-up (v0.1.4)

The live Hillsbrad category's seven Elite IDs are all included. Five confirmed Elite quest IDs have physical objectives in Hillsbrad (three Horde Dun Garok quests and two level-60 cross-zone Purgation Isle quests). Four Hillsbrad-category IDs have objectives in Alterac Mountains. See [Hillsbrad recheck](HILLSBRAD_AUDIT.md). No in-game verification.
