# Hillsbrad Foothills recheck — 2026-12-23

Source: [live Wowhead Forever Hillsbrad Elite list](https://www.wowhead.com/forever/quests/eastern-kingdoms/hillsbrad-foothills/type:1) (7 of 7 displayed; exact IDs). The full 351-ID audit ledger is unchanged in eligibility count. The listing category is not necessarily the physical objective zone.

| ID | Quest | Level / minimum | Faction | Objective zone / subzone |
|---:|---|---|---|---|
| 541 | Battle of Hillsbrad | 30 / 19 | Horde | Hillsbrad / Dun Garok |
| 517 | Elixir of Agony | 30 / 24 | Horde | Hillsbrad / Dun Garok |
| 547 | Humbert's Sword | 30 / 26 | Horde | Hillsbrad / Dun Garok |
| 540 | Preserving Knowledge | 38 / 20 | Alliance | Alterac / Ruins of Alterac |
| 518 | The Crown of Will | 39 / 34 | Horde | Alterac / Ruins of Alterac |
| 519 | The Crown of Will | 41 / 34 | Horde | Alterac / Ruins of Alterac |
| 520 | The Crown of Will | 43 / 34 | Horde | Alterac / Ruins of Alterac |

All seven IDs already existed. The previous record for 517 incorrectly assigned the objective to Tarren Mill / Hillsbrad Fields; the required item comes from object 1727 at Dun Garok. 540's bookcase (1760) is in Alterac (38.4,46.4); the pickup remains in Southshore. The other three Alterac objectives already had the correct objective zone, but their pickup zone is Hillsbrad and must not default to Alterac when placing waypoints.

## Additional cross-zone objectives

| ID | Quest | Level / minimum | Faction | Objective |
|---:|---|---|---|---|
| 8965 | Components of Importance | 60 / 58 | Both | Purgation Isle, Soul Ashes of the Banished |
| 8988 | More Components of Importance | 60 / 58 | Both | Purgation Isle, Soul Ashes of the Banished |

Both start with Bodley in Blackrock Mountain. They are alternative quest-chain branches, not guaranteed to be offered to every eligible character. No unverified pickup coordinates are provided. Their objective coordinate (18.3,77.9) is a source NPC spawn hint; not an exact guaranteed drop location.

The [ForeverGuide reference](https://github.com/prezus/ForeverGuide/tree/main/Data) (NpcDB, QuestDB, ItemDB, ObjectDB) was checked for rank-1/2/3 NPCs spawning in Hillsbrad (zone 267), direct kill objectives and dropped objective items across every indexed quest. The only quest-specific kill/drop matches were 541, 547, 8965 and 8988; other item matches were generic tradeable items such as potions. 517 was confirmed via object pickup rather than a kill or drop objective. This independently supports five confirmed physical Hillsbrad quest IDs, not proof that no unindexed scripted encounter exists.

## Non-Elite candidates reviewed
- [567 Dangerous!](https://www.wowhead.com/forever/quest=567) — four targets 2448, 2449, 2450, 2451 are normal rank, not a known elite-heavy objective area. Deferred rather than shown as elite-area; metadata retained.
- [98071 Brewer's Trade](https://www.wowhead.com/forever/quest=98071) — not Elite-listed; an Alliance delivery inside an Alliance-friendly fort. No required hostile elite encounter.
- [98059 Hillsbrad's Hoard](https://www.wowhead.com/forever/quest=98059), [98094 Scout Support](https://www.wowhead.com/forever/quest=98094), [98095 Valuable Vantages](https://www.wowhead.com/forever/quest=98095) — scripted placement or delivery; no source evidence for required elite combat. Not included as standalone Elite quests.

No client test was performed. Five physical zone records are expected before faction/level/completion restrictions, three of which are Horde-only; the two Purgation Isle records are level-60 chain alternatives. Static and data-load regression checks enforce ID membership, objective subzone, faction, and Alterac pickup map.
