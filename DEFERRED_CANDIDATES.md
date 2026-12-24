# Deferred outdoor elite-area candidates

These **28 quest records** were removed from the active `Zones/*.lua` database during the December 20 source-evidence review. They were **not deleted from the upstream quest database** and can be reinstated after direct evidence of a qualifying outdoor elite encounter is found. Existing prerequisite-chain metadata was preserved.

## No independently established elite combat (22)

| Quest ID | Quest | Reason for deferral |
|---:|---|---|
| 435 | Escorting Erland | Escort; elite attackers not established |
| 5821 | Bodyguard for Hire | Escort; elite attackers not established |
| 6132 | Get Me Out of Here! | Escort; elite attackers not established |
| 2767 | Rescue OOX-22/FE! | Escort; elite attackers not established |
| 98059 | Hillsbrad's Hoard | QuestDB objective credit / placement, not verified elite combat |
| 98095 | Valuable Vantages | QuestDB objective credit / placement, not verified elite combat |
| 3367 | Suntara Stones | Escort; elite attackers not established |
| 8332 | Dukes of the Council | Reagent/crest turn-in, not a direct duke kill objective |
| 8341 | Lords of the Council | Reagent/signet turn-in, not a direct lord kill objective |
| 6523 | Protect Kaya | Escort; elite attackers not established |
| 1393 | Galen's Escape | Escort; elite attackers not established |
| 648 | Rescue OOX-17/TN! | Escort; elite attackers not established |
| 836 | Rescue OOX-09/HL! | Escort; elite attackers not established |
| 2742 | Rin'ji is Trapped! | Escort; elite attackers not established |
| 4904 | Free at Last | Escort; elite attackers not established |
| 4245 | Chasing A-Me 01 | Escort; elite attackers not established |
| 4901 | Guardians of the Altar | Escort; elite attackers not established |
| 3382 | A Crew Under Fire | Outdoor defense; elite attackers not established |
| 88857 | Saving a Sentinel | Escort; elite attackers not established |
| 96811 | Escaping the Shadows | Escort; elite encounter and cave status unverified |
| 92591 | Final Death (Alliance ID) | Bone-pile item-use quest; elite target not established |
| 92592 | Final Death (Horde ID) | Bone-pile item-use quest; elite target not established |

## Objective NPC recorded as normal rank (6)

These are rank-0 entries in `prezus/ForeverGuide/Data/NpcDB.lua`, with kill-target linkage in `QuestDB.lua`. Rank 0 does not establish that a quest is easy or that no elite enemies occur nearby, but **it does not support classifying the named target as an elite NPC**.

| Quest ID | Quest | Objective NPC | NPC ID | Rank |
|---:|---|---|---:|---:|
| 4740 | WANTED: Murkdeep! | Murkdeep | 10323 | 0 |
| 81742 | Duskwood Mission XIII: Defeat Ylanthrius | Ylanthrius | 221204 | 0 |
| 81743 | Duskwood Mission XIV: Defeat Vvarc'zul | Vvarc' Zul | 221206 | 0 |
| 81744 | Duskwood Mission XV: Defeat Amokarok | Amokarok | 221207 | 0 |
| 86585 | Banner of the Fallen | Headsplitter | 269185 | 0 |
| 486 | Ursal the Mauler | Ursal the Mauler | 2039 | 0 |

## Other flagged candidates

The other provisional `eliteArea` records remain active but **not certified**. Some item-collection quests name enemies without a direct `kill` field; target NPC rank and outdoor spawn still require quest-text, NPC, and in-game review. Do not infer elite status from `flags=8`, the quest title, or a named target alone.

## Chain-only allowlist records

The three previously reported allowlist IDs with no active outdoor objective row are valid prerequisite/follow-up metadata in `Chains.lua`:

- **695** — An Apprentice's Enchantment (speak-to prerequisite)
- **697** — Malin's Request (letter delivery)
- **646** — Trol'kalar (weapon delivery)

The validator now reports these as `chain_only_allowlist_ids` rather than treating them as missing quest data. This does **not** independently certify their official Elite designation.

## Reinstatement criteria

Re-add a deferred record only after confirming a relevant elite NPC rank and outdoor spawn, an officially Elite quest classification from a trustworthy source, or clear evidence of a genuinely elite-heavy outdoor objective area. Retain the original quest ID, faction, prerequisites, and physical objective zone.

## Hillsbrad follow-up (December 23)

- **567 — Dangerous!**: not Elite-listed; all four objectives (NPC IDs 2448, 2449, 2450, 2451) are rank 0 in ForeverGuide and are in Hillsbrad town/farms and Azurelode Mine, not Dun Garok. No qualifying elite-area evidence found. Removed the active row; preserved starter and chain metadata. Re-add only on contrary evidence.
- **98071 — Brewer's Trade**: Alliance delivery/collection in friendly Dun Garok, not Elite-listed. Elite dwarves are Alliance-friendly in the reference; no required hostile elite target. Not added.
