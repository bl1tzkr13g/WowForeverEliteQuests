# Complete Wowhead Forever Elite ID reconciliation — 2026-12-23

Source: [Wowhead Forever — Type: Elite](https://www.wowhead.com/forever/quests/type:1), all four pages (100 + 100 + 100 + 51), no additional filter. **351 rows, 351 unique IDs.**

The [machine-readable audit](wowhead_elite_audit.json) records each exact ID, listing category, levels, pre-audit record/visibility status, disposition, source link and rationale. The 203 missing standalone IDs were checked against the ForeverGuide quest/NPC/item/object reference; six absent from that reference were investigated using their individual Wowhead Forever quest pages. We use the listing to establish Elite classification; quest flags in ForeverGuide are not classification evidence.

## Before / after

| Measure | Before | After |
|---|---:|---:|
| Listed IDs with a visible record (before faction/class filters) | 129 | 270 |
| Listed IDs with standalone records | 148 | 271 |
| Listed IDs without standalone records | 203 | 80 |
| Hidden listed records | 19 | 1 |

25 of the 203 were tracked only in prerequisite data; 178 had neither a standalone record nor a chain entry. ID matching and baseline visibility were checked by actually loading the TOC data with a Lua interpreter.

| Disposition | Count |
|---|---:|
| Already visible (retained) | 129 |
| Outdoor IDs added | 123 |
| Existing hidden outdoor IDs restored | 18 |
| Chain or turn-in only | 27 |
| Dungeon/mixed dungeon or unused placeholder | 17 |
| Exact live availability conflict | 33 |
| Seasonal or daily mission wrapper pending policy | 3 |
| Quest level above 60 (minimum may be lower) | 1 |
| **Total** | **351** |

## Root causes and fixes

- **Incomplete source inventory:** the old scan selected elite NPC kill objectives, not all Elite-tagged quest IDs. Of 197 missing IDs present in the reference DB, 161 have no direct kill field; 129 of those have item objectives. Across all 197 source-matched missing IDs, 152 have item objectives. Of 123 added IDs, 104 were matched reference entries with no direct kill field; 16 have direct kill data and three were independently sourced on Wowhead.
- **ID-less legacy seeds:** Arikara and Hypercapacitor Gizmo existed under their names with `elite=true` but without quest IDs. They did not satisfy the runtime display predicate. Removed the obsolete two seeds after replacing them with ID-backed records.
- **Allowlist/UI mismatch:** 19 existing listed IDs were hidden, including Bruuz and both Durotar records. Restored 18; the Argent Hold (5265) is a reward-container step and remains chain-only. Hypercapacitor Gizmo (5151) was already visible after the prior fix but missing strict allowlist membership.
- **Chain-only IDs:** prerequisite metadata is not a standalone browser record. The reconciliation adds outdoor challenge records rather than assuming a chain mention is enough. Added source-backed prerequisite metadata; one-of prerequisite alternatives are represented separately from mandatory prerequisites.
- **Category is not objective location:** for example, Arikara starts in Thunder Bluff, is fought in Thousand Needles, and ends at Whitereach Post. The Human, Ras Frostwhisper is a Western Plaguelands pickup with a Stromgarde objective in Arathi Highlands.
- **Incomplete upstream records:** Stomping Giants (94401), Blackmaw Counter-Offensive (86814) and Pin Cushion (89381) were confirmed using their individual Forever pages despite being absent from ForeverGuide. Other absent-source IDs were assigned individual dispositions.

## Boundaries and validation

- The 123 new quest IDs produce 127 objective-zone rows, including intentional cross-zone records for the Hunter demon challenge and Nothing But The Truth. Source reference coordinates are hints, not in-game verified positions; only known coordinates are supplied. 111 new rows have pickup coordinates, 25 have objective coordinate hints; 16 and 102 respectively remain unmapped. No invented positions or raw quest text were added.
- Exact listing level and minimum level were preferred where the reference DB disagreed. In-game availability, objective position, faction/race/class and prerequisite metadata still require further validation. Source race-mask subsets are recorded as provisional notes, not enforced by the UI.
- The 33 availability conflicts are deliberately not asserted unavailable: the reference marks them hidden/removed but Wowhead lists them. See each ID's rationale and source; some may be active on the live realm.
- The 87 pre-existing visible IDs absent from the explicit Wowhead Elite filter are unchanged. They may be eligible elite-area/NPC encounters rather than flagged Elite quests; auditing their eligibility is separate from the requested omission audit.
- The full snapshot is pinned for reproducibility, not a live feed. Future changes to Wowhead require a refreshed source snapshot.
- No in-game testing was performed. The Lua data-load regression and static validator require all included IDs to be actually visible and allowlisted, and the independently confirmed quests to stay present. All 351 IDs must retain a disposition. A regression checks the exact Arikara chain.

## Missing standalone IDs: per-ID result

Each row links to the exact **Forever** quest; the JSON audit includes more detailed objective evidence and reference flags. This is not a claim that excluded or pending IDs are permanently unavailable.

| Quest ID | Quest | Listing category | Disposition | Objective zone(s), where added |
|---:|---|---|---|---|
| [646](https://www.wowhead.com/forever/quest=646) | Trol'kalar | Arathi Highlands | Chain/turn-in only | — |
| [695](https://www.wowhead.com/forever/quest=695) | An Apprentice's Enchantment | Arathi Highlands | Chain/turn-in only | — |
| [697](https://www.wowhead.com/forever/quest=697) | Malin's Request | Arathi Highlands | Chain/turn-in only | — |
| [908](https://www.wowhead.com/forever/quest=908) | Amongst the Ruins | Ashenvale | Dungeon/unused | — |
| [909](https://www.wowhead.com/forever/quest=909) | Baron Aquanis | Ashenvale | Dungeon/unused | — |
| [3602](https://www.wowhead.com/forever/quest=3602) | Azsharite | Azshara | Added outdoor | Azshara |
| [86814](https://www.wowhead.com/forever/quest=86814) | Blackmaw Counter-Offensive | Azshara | Added outdoor | Azshara |
| [705](https://www.wowhead.com/forever/quest=705) | Pearl Diving | Badlands | Added outdoor | Stranglethorn Vale |
| [706](https://www.wowhead.com/forever/quest=706) | Fiery Blaze Enchantments | Badlands | Added outdoor | Badlands |
| [2203](https://www.wowhead.com/forever/quest=2203) | Badlands Reagent Run II | Badlands | Added outdoor | Badlands |
| [8481](https://www.wowhead.com/forever/quest=8481) | The Root of All Evil | Blackmaw Hold | Added outdoor | Winterspring |
| [3911](https://www.wowhead.com/forever/quest=3911) | The Last Element | Blackrock Depths | Dungeon/unused | — |
| [8962](https://www.wowhead.com/forever/quest=8962) | Components of Importance | Blackrock Mountain | Added outdoor | Silithus |
| [8963](https://www.wowhead.com/forever/quest=8963) | Components of Importance | Blackrock Mountain | Added outdoor | Winterspring |
| [8964](https://www.wowhead.com/forever/quest=8964) | Components of Importance | Blackrock Mountain | Added outdoor | Eastern Plaguelands |
| [8965](https://www.wowhead.com/forever/quest=8965) | Components of Importance | Blackrock Mountain | Added outdoor | Hillsbrad Foothills |
| [8985](https://www.wowhead.com/forever/quest=8985) | More Components of Importance | Blackrock Mountain | Added outdoor | Winterspring |
| [8986](https://www.wowhead.com/forever/quest=8986) | More Components of Importance | Blackrock Mountain | Added outdoor | Silithus |
| [8987](https://www.wowhead.com/forever/quest=8987) | More Components of Importance | Blackrock Mountain | Added outdoor | Eastern Plaguelands |
| [8988](https://www.wowhead.com/forever/quest=8988) | More Components of Importance | Blackrock Mountain | Added outdoor | Hillsbrad Foothills |
| [9051](https://www.wowhead.com/forever/quest=9051) | Toxic Test | Druid | Added outdoor | Un'Goro Crater |
| [1383](https://www.wowhead.com/forever/quest=1383) | Nothing But The Truth | Duskwood | Added outdoor | Swamp of Sorrows / Desolace |
| [1166](https://www.wowhead.com/forever/quest=1166) | Overlord Mok'Morokk's Concern | Dustwallow Marsh | Added outdoor | Dustwallow Marsh |
| [1172](https://www.wowhead.com/forever/quest=1172) | The Brood of Onyxia | Dustwallow Marsh | Added outdoor | Dustwallow Marsh |
| [8970](https://www.wowhead.com/forever/quest=8970) | I See Alcaz Island In Your Future... | Dustwallow Marsh | Added outdoor | Dustwallow Marsh |
| [5153](https://www.wowhead.com/forever/quest=5153) | A Strange Historian | Eastern Plaguelands | Added outdoor | Western Plaguelands |
| [5264](https://www.wowhead.com/forever/quest=5264) | Lord Maxwell Tyrosus | Eastern Plaguelands | Chain/turn-in only | — |
| [5464](https://www.wowhead.com/forever/quest=5464) | Menethil's Gift | Eastern Plaguelands | Chain/turn-in only | — |
| [6145](https://www.wowhead.com/forever/quest=6145) | The Crimson Courier | Eastern Plaguelands | Added outdoor | Eastern Plaguelands |
| [6146](https://www.wowhead.com/forever/quest=6146) | Nathanos' Ruse | Eastern Plaguelands | Added outdoor | Eastern Plaguelands |
| [6147](https://www.wowhead.com/forever/quest=6147) | Return to Nathanos | Eastern Plaguelands | Chain/turn-in only | — |
| [6185](https://www.wowhead.com/forever/quest=6185) | The Eastern Plagues | Eastern Plaguelands | Added outdoor | Eastern Plaguelands |
| [91752](https://www.wowhead.com/forever/quest=91752) | The Big Picture | Elwynn Forest | Added outdoor | Elwynn Forest |
| [91775](https://www.wowhead.com/forever/quest=91775) | Book Return | Elwynn Forest | Added outdoor | Elwynn Forest |
| [91777](https://www.wowhead.com/forever/quest=91777) | Rare Books | Elwynn Forest | Added outdoor | Elwynn Forest |
| [5156](https://www.wowhead.com/forever/quest=5156) | Verifying the Corruption | Felwood | Added outdoor | Felwood |
| [3062](https://www.wowhead.com/forever/quest=3062) | Dark Heart | Feralas | Added outdoor | Feralas |
| [3127](https://www.wowhead.com/forever/quest=3127) | Mountain Giant Muisek | Feralas | Added outdoor | Feralas |
| [2971](https://www.wowhead.com/forever/quest=2971) | <UNUSED> | Gnomeregan | Dungeon/unused | — |
| [7636](https://www.wowhead.com/forever/quest=7636) | Stave of the Ancients | Hunter | Added outdoor | Un'Goro Crater / Winterspring / Silithus / Burning Steppes |
| [2946](https://www.wowhead.com/forever/quest=2946) | Seeing What Happens | Ironforge | Added outdoor | Tanaris |
| [2977](https://www.wowhead.com/forever/quest=2977) | Return to Ironforge | Ironforge | Chain/turn-in only | — |
| [3201](https://www.wowhead.com/forever/quest=3201) | At Last! | Ironforge | Chain/turn-in only | — |
| [278](https://www.wowhead.com/forever/quest=278) | A Dark Threat Looms | Loch Modan | Added outdoor | Loch Modan |
| [2501](https://www.wowhead.com/forever/quest=2501) | Badlands Reagent Run II | Loch Modan | Added outdoor | Badlands |
| [3182](https://www.wowhead.com/forever/quest=3182) | Proof of Deed | Loch Modan | Chain/turn-in only | — |
| [1955](https://www.wowhead.com/forever/quest=1955) | The Exorcism | Mage | Added outdoor | Dustwallow Marsh |
| [91794](https://www.wowhead.com/forever/quest=91794) | Flags of Our Forebears | Mount Hyjal | Added outdoor | Mount Hyjal |
| [91923](https://www.wowhead.com/forever/quest=91923) | Celastrus the Bitter | Mount Hyjal | Added outdoor | Mount Hyjal |
| [92169](https://www.wowhead.com/forever/quest=92169) | Paying Back the Pact | Mount Hyjal | Added outdoor | Mount Hyjal |
| [92833](https://www.wowhead.com/forever/quest=92833) | Ve'han's Fall | Mount Hyjal | Added outdoor | Mount Hyjal |
| [92959](https://www.wowhead.com/forever/quest=92959) | The Dying Ancients | Mount Hyjal | Added outdoor | Mount Hyjal |
| [93422](https://www.wowhead.com/forever/quest=93422) | Blackthorne Blackout | Mount Hyjal | Added outdoor | Mount Hyjal |
| [95273](https://www.wowhead.com/forever/quest=95273) | Water of Hyjal | Mount Hyjal | Added outdoor | Mount Hyjal |
| [96255](https://www.wowhead.com/forever/quest=96255) | Amalgamated Marrow | Mount Hyjal | Added outdoor | Mount Hyjal |
| [96558](https://www.wowhead.com/forever/quest=96558) | Soldier's Solace | Mount Hyjal | Added outdoor | Mount Hyjal |
| [96983](https://www.wowhead.com/forever/quest=96983) | Yashiro's Windwalk | Mount Hyjal | Added outdoor | Mount Hyjal |
| [97490](https://www.wowhead.com/forever/quest=97490) | Halt the Hail | Mount Hyjal | Added outdoor | Winterspring |
| [98427](https://www.wowhead.com/forever/quest=98427) | Ceasing Operations | Mulgore | Added outdoor | Mulgore |
| [89340](https://www.wowhead.com/forever/quest=89340) | Preposterously Prosed Postage | New Avalon | Chain/turn-in only | — |
| [89381](https://www.wowhead.com/forever/quest=89381) | Pin Cushion | New Avalon | Added outdoor | Eastern Plaguelands |
| [82068](https://www.wowhead.com/forever/quest=82068) | Fight the Nightmare Incursions | Nightmare Incursions | Event/daily review | — |
| [1655](https://www.wowhead.com/forever/quest=1655) | Bailor's Ore Shipment | Paladin | Availability review | — |
| [95042](https://www.wowhead.com/forever/quest=95042) | Seeking the Kor Gem | Paladin | Availability review | — |
| [93604](https://www.wowhead.com/forever/quest=93604) | Agamaggan's Blood | Razorfen Downs | Dungeon/unused | — |
| [115](https://www.wowhead.com/forever/quest=115) | Shadow Magic | Redridge Mountains | Added outdoor | Redridge Mountains |
| [248](https://www.wowhead.com/forever/quest=248) | Looking Further | Redridge Mountains | Added outdoor | Redridge Mountains |
| [94533](https://www.wowhead.com/forever/quest=94533) | Snargl's Snout | Riverglades | Added outdoor | Riverglades |
| [94679](https://www.wowhead.com/forever/quest=94679) | Snargl's Snout | Riverglades | Added outdoor | Riverglades |
| [94926](https://www.wowhead.com/forever/quest=94926) | Drop the Hammer | Riverglades | Added outdoor | Riverglades |
| [95120](https://www.wowhead.com/forever/quest=95120) | WANTED: Old Rot-Chum | Riverglades | Added outdoor | Riverglades |
| [95433](https://www.wowhead.com/forever/quest=95433) | Death to the Executioner | Riverglades | Added outdoor | Riverglades |
| [95562](https://www.wowhead.com/forever/quest=95562) | Cut Off the Heads | Riverglades | Added outdoor | Riverglades |
| [95882](https://www.wowhead.com/forever/quest=95882) | WANTED: Scoutmaster Vargas | Riverglades | Added outdoor | Riverglades |
| [95912](https://www.wowhead.com/forever/quest=95912) | WANTED: Blademaster Kaijo | Riverglades | Added outdoor | Riverglades |
| [95986](https://www.wowhead.com/forever/quest=95986) | King of the Wild Plains | Riverglades | Added outdoor | Riverglades |
| [95991](https://www.wowhead.com/forever/quest=95991) | WANTED: Ghostmaw | Riverglades | Added outdoor | Riverglades |
| [95992](https://www.wowhead.com/forever/quest=95992) | WANTED: Ghostmaw | Riverglades | Added outdoor | Riverglades |
| [96085](https://www.wowhead.com/forever/quest=96085) | Upstream Contamination | Riverglades | Added outdoor | Riverglades |
| [96105](https://www.wowhead.com/forever/quest=96105) | King of the Wild Plains | Riverglades | Added outdoor | Riverglades |
| [2359](https://www.wowhead.com/forever/quest=2359) | Klaven's Tower | Rogue | Added outdoor | Westfall |
| [2478](https://www.wowhead.com/forever/quest=2478) | Mission: Possible But Not Probable | Rogue | Added outdoor | The Barrens |
| [1051](https://www.wowhead.com/forever/quest=1051) | Vorrel's Revenge | Scarlet Monastery | Added outdoor | Alterac Mountains |
| [3181](https://www.wowhead.com/forever/quest=3181) | The Horn of the Beast | Searing Gorge | Added outdoor | Searing Gorge |
| [3452](https://www.wowhead.com/forever/quest=3452) | The Flame's Casing | Searing Gorge | Added outdoor | Searing Gorge |
| [7704](https://www.wowhead.com/forever/quest=7704) | Look at the Size of It! | Searing Gorge | Availability review | — |
| [1005](https://www.wowhead.com/forever/quest=1005) | What Lurks Beyond | Shadowfang Keep | Dungeon/unused | — |
| [1006](https://www.wowhead.com/forever/quest=1006) | What Lies Beyond | Shadowfang Keep | Dungeon/unused | — |
| [79366](https://www.wowhead.com/forever/quest=79366) | Heed My Call | Shaman | Added outdoor | Thousand Needles |
| [96135](https://www.wowhead.com/forever/quest=96135) | Heed My Call | Shaman | Added outdoor | Thousand Needles |
| [99258](https://www.wowhead.com/forever/quest=99258) | Mana Mania | Shen'dralas | Added outdoor | Shen'dralas |
| [8301](https://www.wowhead.com/forever/quest=8301) | The Path of the Righteous | Silithus | Added outdoor | Silithus |
| [8302](https://www.wowhead.com/forever/quest=8302) | The Hand of the Righteous | Silithus | Availability review | — |
| [8304](https://www.wowhead.com/forever/quest=8304) | Dearest Natalia | Silithus | Chain/turn-in only | — |
| [8306](https://www.wowhead.com/forever/quest=8306) | Into The Maw of Madness | Silithus | Added outdoor | Silithus |
| [8308](https://www.wowhead.com/forever/quest=8308) | Brann Bronzebeard's Lost Letter | Silithus | Added outdoor | Silithus |
| [8309](https://www.wowhead.com/forever/quest=8309) | Glyph Chasing | Silithus | Added outdoor | Silithus |
| [8310](https://www.wowhead.com/forever/quest=8310) | Breaking the Code | Silithus | Added outdoor | Silithus |
| [8331](https://www.wowhead.com/forever/quest=8331) | Aurel Goldleaf | Silithus | Chain/turn-in only | — |
| [8332](https://www.wowhead.com/forever/quest=8332) | Dukes of the Council | Silithus | Added outdoor | Silithus |
| [8341](https://www.wowhead.com/forever/quest=8341) | Lords of the Council | Silithus | Added outdoor | Silithus |
| [8348](https://www.wowhead.com/forever/quest=8348) | Signet of the Dukes | Silithus | Added outdoor | Silithus |
| [8349](https://www.wowhead.com/forever/quest=8349) | Bor Wildmane | Silithus | Chain/turn-in only | — |
| [8361](https://www.wowhead.com/forever/quest=8361) | Abyssal Contacts | Silithus | Added outdoor | Silithus |
| [8362](https://www.wowhead.com/forever/quest=8362) | Abyssal Crests | Silithus | Availability review | — |
| [8363](https://www.wowhead.com/forever/quest=8363) | Abyssal Signets | Silithus | Availability review | — |
| [8498](https://www.wowhead.com/forever/quest=8498) | Twilight Battle Orders | Silithus | Availability review | — |
| [8501](https://www.wowhead.com/forever/quest=8501) | Target: Hive'Ashi Stingers | Silithus | Availability review | — |
| [8502](https://www.wowhead.com/forever/quest=8502) | Target: Hive'Ashi Workers | Silithus | Availability review | — |
| [8507](https://www.wowhead.com/forever/quest=8507) | Field Duty | Silithus | Availability review | — |
| [8534](https://www.wowhead.com/forever/quest=8534) | Hive'Zora Scout Report | Silithus | Availability review | — |
| [8535](https://www.wowhead.com/forever/quest=8535) | Hoary Templar | Silithus | Availability review | — |
| [8536](https://www.wowhead.com/forever/quest=8536) | Earthen Templar | Silithus | Availability review | — |
| [8537](https://www.wowhead.com/forever/quest=8537) | Crimson Templar | Silithus | Availability review | — |
| [8538](https://www.wowhead.com/forever/quest=8538) | The Four Dukes | Silithus | Availability review | — |
| [8539](https://www.wowhead.com/forever/quest=8539) | Target: Hive'Zora Hive Sisters | Silithus | Availability review | — |
| [8687](https://www.wowhead.com/forever/quest=8687) | Target: Hive'Zora Tunnelers | Silithus | Availability review | — |
| [8731](https://www.wowhead.com/forever/quest=8731) | Field Duty | Silithus | Availability review | — |
| [8737](https://www.wowhead.com/forever/quest=8737) | Azure Templar | Silithus | Availability review | — |
| [8738](https://www.wowhead.com/forever/quest=8738) | Hive'Regal Scout Report | Silithus | Availability review | — |
| [8739](https://www.wowhead.com/forever/quest=8739) | Hive'Ashi Scout Report | Silithus | Availability review | — |
| [8740](https://www.wowhead.com/forever/quest=8740) | Twilight Marauders | Silithus | Availability review | — |
| [8770](https://www.wowhead.com/forever/quest=8770) | Target: Hive'Ashi Defenders | Silithus | Availability review | — |
| [8771](https://www.wowhead.com/forever/quest=8771) | Target: Hive'Ashi Sandstalkers | Silithus | Availability review | — |
| [8772](https://www.wowhead.com/forever/quest=8772) | Target: Hive'Zora Waywatchers | Silithus | Availability review | — |
| [8773](https://www.wowhead.com/forever/quest=8773) | Target: Hive'Zora Reavers | Silithus | Availability review | — |
| [8774](https://www.wowhead.com/forever/quest=8774) | Target: Hive'Regal Ambushers | Silithus | Availability review | — |
| [8775](https://www.wowhead.com/forever/quest=8775) | Target: Hive'Regal Spitfires | Silithus | Availability review | — |
| [8776](https://www.wowhead.com/forever/quest=8776) | Target: Hive'Regal Slavemakers | Silithus | Availability review | — |
| [8777](https://www.wowhead.com/forever/quest=8777) | Target: Hive'Regal Burrowers | Silithus | Availability review | — |
| [8829](https://www.wowhead.com/forever/quest=8829) | The Ultimate Deception | Silithus | Dungeon/unused | — |
| [84213](https://www.wowhead.com/forever/quest=84213) | Rift Away | South Seas | Above level scope | — |
| [1089](https://www.wowhead.com/forever/quest=1089) | The Den | Stonetalon Mountains | Added outdoor | Stonetalon Mountains |
| [1090](https://www.wowhead.com/forever/quest=1090) | Gerenzo's Orders | Stonetalon Mountains | Added outdoor | Stonetalon Mountains |
| [6283](https://www.wowhead.com/forever/quest=6283) | Bloodfury Bloodline | Stonetalon Mountains | Added outdoor | Stonetalon Mountains |
| [6481](https://www.wowhead.com/forever/quest=6481) | Earthen Arise | Stonetalon Mountains | Added outdoor | Stonetalon Mountains |
| [1448](https://www.wowhead.com/forever/quest=1448) | In Search of The Temple | Stormwind City | Added outdoor | Swamp of Sorrows |
| [6182](https://www.wowhead.com/forever/quest=6182) | The First and the Last | Stormwind City | Chain/turn-in only | — |
| [6183](https://www.wowhead.com/forever/quest=6183) | Honor the Dead | Stormwind City | Chain/turn-in only | — |
| [6186](https://www.wowhead.com/forever/quest=6186) | The Blightcaller Cometh | Stormwind City | Chain/turn-in only | — |
| [193](https://www.wowhead.com/forever/quest=193) | Panther Mastery | Stranglethorn Vale | Added outdoor | Stranglethorn Vale |
| [197](https://www.wowhead.com/forever/quest=197) | Raptor Mastery | Stranglethorn Vale | Added outdoor | Stranglethorn Vale |
| [202](https://www.wowhead.com/forever/quest=202) | Colonel Kurzen | Stranglethorn Vale | Added outdoor | Stranglethorn Vale |
| [591](https://www.wowhead.com/forever/quest=591) | The Mind's Eye | Stranglethorn Vale | Added outdoor | Stranglethorn Vale |
| [611](https://www.wowhead.com/forever/quest=611) | The Curse of the Tides | Stranglethorn Vale | Added outdoor | Stranglethorn Vale |
| [613](https://www.wowhead.com/forever/quest=613) | Cracking Maury's Foot | Stranglethorn Vale | Added outdoor | Stranglethorn Vale |
| [614](https://www.wowhead.com/forever/quest=614) | The Captain's Chest | Stranglethorn Vale | Availability review | — |
| [618](https://www.wowhead.com/forever/quest=618) | Facing Negolash | Stranglethorn Vale | Availability review | — |
| [628](https://www.wowhead.com/forever/quest=628) | Excelsior | Stranglethorn Vale | Added outdoor | Stranglethorn Vale |
| [630](https://www.wowhead.com/forever/quest=630) | Message in a Bottle | Stranglethorn Vale | Added outdoor | Stranglethorn Vale |
| [3385](https://www.wowhead.com/forever/quest=3385) | The Undermarket | Tailoring | Added outdoor | Searing Gorge |
| [98403](https://www.wowhead.com/forever/quest=98403) | Twisted Hatred | Teldrassil | Added outdoor | Teldrassil |
| [97250](https://www.wowhead.com/forever/quest=97250) | Wrongly Blamed, Justly Corrected | The Barrens | Added outdoor | The Barrens |
| [2935](https://www.wowhead.com/forever/quest=2935) | Consult Master Gadrin | The Hinterlands | Chain/turn-in only | — |
| [2993](https://www.wowhead.com/forever/quest=2993) | Return to the Hinterlands | The Hinterlands | Chain/turn-in only | — |
| [7816](https://www.wowhead.com/forever/quest=7816) | Gammerita, Mon! | The Hinterlands | Added outdoor | The Hinterlands |
| [7846](https://www.wowhead.com/forever/quest=7846) | Recover the Key! | The Hinterlands | Added outdoor | The Hinterlands |
| [7847](https://www.wowhead.com/forever/quest=7847) | Return to Primal Torntusk | The Hinterlands | Chain/turn-in only | — |
| [7849](https://www.wowhead.com/forever/quest=7849) | Separation Anxiety | The Hinterlands | Added outdoor | The Hinterlands |
| [7850](https://www.wowhead.com/forever/quest=7850) | Dark Vessels | The Hinterlands | Added outdoor | The Hinterlands |
| [1107](https://www.wowhead.com/forever/quest=1107) | Encrusted Tail Fins | Thousand Needles | Added outdoor | Stranglethorn Vale |
| [5088](https://www.wowhead.com/forever/quest=5088) | Arikara | Thousand Needles | Added outdoor | Thousand Needles |
| [2966](https://www.wowhead.com/forever/quest=2966) | Seeing What Happens | Thunder Bluff | Added outdoor | Tanaris |
| [2967](https://www.wowhead.com/forever/quest=2967) | Return to Thunder Bluff | Thunder Bluff | Chain/turn-in only | — |
| [99156](https://www.wowhead.com/forever/quest=99156) | Rear Guard Patrol | Tirisfal Glades | Added outdoor | Tirisfal Glades |
| [94401](https://www.wowhead.com/forever/quest=94401) | Stomping Giants | Un'Goro Crater | Added outdoor | Un'Goro Crater |
| [97985](https://www.wowhead.com/forever/quest=97985) | Thundering Hearts | Undercity | Added outdoor | Thousand Needles |
| [999](https://www.wowhead.com/forever/quest=999) | When Dreams Turn to Nightmares | Wailing Caverns | Dungeon/unused | — |
| [1500](https://www.wowhead.com/forever/quest=1500) | Waking Naralex | Wailing Caverns | Dungeon/unused | — |
| [4961](https://www.wowhead.com/forever/quest=4961) | Cleansing of the Orb of Orahil | Warlock | Added outdoor | Dustwallow Marsh |
| [7582](https://www.wowhead.com/forever/quest=7582) | The Prison's Casing | Warlock | Added outdoor | Winterspring |
| [7583](https://www.wowhead.com/forever/quest=7583) | Suppression | Warlock | Added outdoor | Blasted Lands |
| [7603](https://www.wowhead.com/forever/quest=7603) | Kroshius' Infernal Core | Warlock | Added outdoor | Felwood |
| [1701](https://www.wowhead.com/forever/quest=1701) | Fire Hardened Mail | Warrior | Dungeon/unused | — |
| [1713](https://www.wowhead.com/forever/quest=1713) | The Summoning | Warrior | Added outdoor | Alterac Mountains |
| [105](https://www.wowhead.com/forever/quest=105) | Alas, Andorhal | Western Plaguelands | Added outdoor | Western Plaguelands |
| [211](https://www.wowhead.com/forever/quest=211) | Alas, Andorhal | Western Plaguelands | Added outdoor | Western Plaguelands |
| [5098](https://www.wowhead.com/forever/quest=5098) | All Along the Watchtowers | Western Plaguelands | Added outdoor | Western Plaguelands |
| [5162](https://www.wowhead.com/forever/quest=5162) | Wrath of the Blue Flight | Western Plaguelands | Chain/turn-in only | — |
| [5164](https://www.wowhead.com/forever/quest=5164) | Catalogue of the Wayward | Western Plaguelands | Chain/turn-in only | — |
| [5166](https://www.wowhead.com/forever/quest=5166) | Breastplate of the Chromatic Flight | Western Plaguelands | Dungeon/unused | — |
| [5167](https://www.wowhead.com/forever/quest=5167) | Legplates of the Chromatic Defier | Western Plaguelands | Dungeon/unused | — |
| [5462](https://www.wowhead.com/forever/quest=5462) | The Dying, Ras Frostwhisper | Western Plaguelands | Chain/turn-in only | — |
| [5465](https://www.wowhead.com/forever/quest=5465) | Soulbound Keepsake | Western Plaguelands | Chain/turn-in only | — |
| [6184](https://www.wowhead.com/forever/quest=6184) | Flint Shadowmore | Western Plaguelands | Chain/turn-in only | — |
| [303](https://www.wowhead.com/forever/quest=303) | The Dark Iron War | Wetlands | Added outdoor | Wetlands |
| [304](https://www.wowhead.com/forever/quest=304) | A Grim Task | Wetlands | Added outdoor | Wetlands |
| [631](https://www.wowhead.com/forever/quest=631) | The Thandol Span | Wetlands | Added outdoor | Wetlands |
| [87318](https://www.wowhead.com/forever/quest=87318) | Hearts of the Lost | Wetlands | Added outdoor | Wetlands |
| [87491](https://www.wowhead.com/forever/quest=87491) | Spark of Freedom | Wetlands | Added outdoor | Wetlands |
| [88756](https://www.wowhead.com/forever/quest=88756) | Bring Back a Bang | Wetlands | Added outdoor | Wetlands |
| [88757](https://www.wowhead.com/forever/quest=88757) | Accessories of the Lost | Wetlands | Added outdoor | Wetlands |
| [88758](https://www.wowhead.com/forever/quest=88758) | Sentiments of the Lost | Wetlands | Chain/turn-in only | — |
| [98216](https://www.wowhead.com/forever/quest=98216) | Understanding Our Present | Wetlands | Added outdoor | Wetlands |
| [98293](https://www.wowhead.com/forever/quest=98293) | Forced Disarmament | Wetlands | Added outdoor | Wetlands |
| [6983](https://www.wowhead.com/forever/quest=6983) | You're a Mean One... | Winter Veil | Event/daily review | — |
| [7043](https://www.wowhead.com/forever/quest=7043) | You're a Mean One... | Winter Veil | Event/daily review | — |
| [5063](https://www.wowhead.com/forever/quest=5063) | Cap of the Scarlet Savant | Winterspring | Dungeon/unused | — |
| [5067](https://www.wowhead.com/forever/quest=5067) | Leggings of Arcana | Winterspring | Dungeon/unused | — |
| [5068](https://www.wowhead.com/forever/quest=5068) | Breastplate of Bloodthirst | Winterspring | Dungeon/unused | — |
| [5124](https://www.wowhead.com/forever/quest=5124) | Fiery Plate Gauntlets | Winterspring | Dungeon/unused | — |
| [5981](https://www.wowhead.com/forever/quest=5981) | Rampaging Giants | Winterspring | Availability review | — |
| [93318](https://www.wowhead.com/forever/quest=93318) | WANTED: Vulgara the Insatiable | Zephras Isle | Added outdoor | Zephras Isle |

## Hidden existing IDs

- [255](https://www.wowhead.com/forever/quest=255) Mercenaries: Restored visibility
- [1100](https://www.wowhead.com/forever/quest=1100) Lonebrow's Journal: Restored visibility
- [1424](https://www.wowhead.com/forever/quest=1424) Pool of Tears: Restored visibility
- [2078](https://www.wowhead.com/forever/quest=2078) Gyromast's Revenge: Restored visibility
- [2721](https://www.wowhead.com/forever/quest=2721) Kirith: Restored visibility
- [2937](https://www.wowhead.com/forever/quest=2937) Summoning Shadra: Restored visibility
- [2944](https://www.wowhead.com/forever/quest=2944) The Super Snapper FX: Restored visibility
- [2954](https://www.wowhead.com/forever/quest=2954) The Stone Watcher: Restored visibility
- [3514](https://www.wowhead.com/forever/quest=3514) Horde Presence: Restored visibility
- [5065](https://www.wowhead.com/forever/quest=5065) The Lost Tablets of Mosh'aru: Restored visibility
- [5247](https://www.wowhead.com/forever/quest=5247) Fragments of the Past: Restored visibility
- [5265](https://www.wowhead.com/forever/quest=5265) The Argent Hold: Chain/turn-in only
- [5461](https://www.wowhead.com/forever/quest=5461) The Human, Ras Frostwhisper: Restored visibility
- [8606](https://www.wowhead.com/forever/quest=8606) Decoy!: Restored visibility
- [92706](https://www.wowhead.com/forever/quest=92706) WANTED: Bruuz: Restored visibility
- [96876](https://www.wowhead.com/forever/quest=96876) Ukor's Lost Pack: Restored visibility
- [97386](https://www.wowhead.com/forever/quest=97386) The Offense of Grom'gol: Restored visibility
- [97405](https://www.wowhead.com/forever/quest=97405) Noise Complaints: Restored visibility
- [99052](https://www.wowhead.com/forever/quest=99052) Threat from Below: Restored visibility

## Hillsbrad follow-up (v0.1.4)

See [HILLSBRAD_AUDIT.md](HILLSBRAD_AUDIT.md). The 351-ID listing and 270 listed visible IDs are unchanged. Physical zones, faction and pickup maps were corrected for Hillsbrad-category quests; two cross-category Purgation Isle quests now have subzone/coordinate hints. One extra visible non-listed candidate (567) was deferred after verifying its normal-rank targets, so the original 87 extra visible IDs is a historical pre-follow-up count.
