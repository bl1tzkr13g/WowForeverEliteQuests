# Quest catalog validation — 2026-12-18

## Scope
Static review of the current repository against the public WoW Forever elite quest index and the public Forever Guide QuestDB/NpcDB. **Not** an in-game validation or a complete 351-record comparison.

## Findings

- **37 outdoor zone names** are present in ZoneCatalog.lua. Zone names are navigation coverage, not proof of quest coverage.
- **18 user-supplied seed entries** in Data.lua lack quest IDs and cannot reliably use completed/in-log detection.
- **25 elite-NPC-kill candidates** in Candidates.lua are not proven to be quests flagged Elite. Elite creature rank is not the same as Elite quest classification.
- **55 source-matched quest rows** in EliteIndexBatch.lua have provisional *category* zones, not verified objective subzones. Some may involve dungeon or cross-zone objectives.
- **2 Durotar rows** have IDs but need quest-type confirmation and exact objective coordinates. Do not mark Durotar complete.
- **6 duplicate quest IDs across source files**: 3962, 5121, 6148, 7862, 92867, 95885. The AddRecords ID guard suppresses these at runtime but first-seen entries may have less precise metadata.
- The public elite quest index lists **351 records** across levels and categories, including some quests above level 60, events, class quests, dungeon-adjacent objectives, and repeat entries. 351 is *not* the target outdoor level-1–60 count without filtering.
- The addon does not currently implement faction filtering, quest-giver map pins, or verified prerequisite-chain availability.
- UI coordinate fallback displays 0,0 for missing positions, which is misleading. This should be fixed before relying on the map for quest pickups.

## Validation rules for completion
A zone is complete only when every Forever quest flagged Elite with an outdoor objective in that zone (including one-off encounters and cross-zone chains) is checked for: exact quest ID, quest type, faction/class eligibility, required and displayed level, objective zone/subzone/coordinates, quest pickup NPC/item/coordinates, prerequisite IDs, and duplicate handling. Verify map placement and state detection in the game client.

## Status
**All 37 zones: NOT CERTIFIED COMPLETE.** Existing entries are a working research queue, not a finished catalog.

References:
- https://www.wowhead.com/forever/quests/type:1
- https://github.com/prezus/ForeverGuide

## Subsequent complete ID reconciliation (2026-12-23)

See [ELITE_COVERAGE_AUDIT.md](ELITE_COVERAGE_AUDIT.md) and [wowhead_elite_audit.json](wowhead_elite_audit.json) for all 351 IDs and their individual dispositions. The December 18 audit above describes the prior partial implementation; the ID coverage gap is now explicitly tracked and checked in CI. In-game and coordinate certification remains outstanding.
