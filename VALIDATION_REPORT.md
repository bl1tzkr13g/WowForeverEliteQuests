## Quest pickup cleanup completed — December 21, 2026

Both requested passes were implemented and committed, with no in-game testing requested.

**28 object-started quests:** `ObjectStarterBatch.lua` maps QuestDB `sobj` to ObjectDB `starts`, using the actual gameobject name and a source spawn coordinate. Six quests have multiple valid gameobjects; their alternative locations are retained in `pickupAlternates`. The UI displays alternate pickup locations. Gameobject coordinates are zone coordinates, not WoW client UI map IDs.

**Remaining pickup metadata:** `SupplementalPickupBatch.lua` adds 25 NPC quest starters (22 keyed and 3 unkeyed NpcDB spawn formats) with source coordinates. `ItemStarterBatch.lua` identifies 11 item-started quests, labels them as item drops rather than NPC quest givers, and provides one observed source mob spawn (or the verified journal object location for quest 1100). Sample mob waypoints are **not** guaranteed spawns. Hidden legacy Smotts quests 614 and 618 were replaced in the curated Stranglethorn list with active Forever IDs 8551 and 8554, with actual NPC pickup coordinates and objective locations.

**CI results:** run `50710844810` completed successfully and reported **zero pickup_metadata_incomplete** and **zero object_starter_needs_review**. It still reported **217 objective_coordinates_missing** and **30 unverified_elite_area** across all curated/provisional records. One source-title discrepancy for quest 5147 remains, plus an escaped-apostrophe mismatch for quest 8551 which was corrected immediately afterward.

**Caveats:** Static source-backed pickup coverage is not a substitute for verifying every Wowhead coordinate or an in-game waypoint test. Source NPC sample spawn coordinates are labeled accordingly; 217 missing objective waypoints remain a separate follow-up task.

### Completed expanded audit results (GitHub Actions 50708310516)

The corrected validator completed successfully. It reported:
- **64** quest records with incomplete pickup metadata after the six source-backed enrichment batches.
- **220** quest records with no explicit objective coordinates.
- **28** object-started quests needing poster/gameobject pickup review.
- **30** provisional elite-area records still requiring encounter evidence.
- **7** source-level discrepancies (3 quest levels, 4 minimum levels), **all corrected** in `Zones/Ashenvale.lua` for IDs 1012, 1017, 1031, 6621 and 6641.
- **1** remaining quest-title discrepancy: 5147, for which the current Wowhead Forever title differs from ForeverGuide's older QuestDB label.
- No invalid coordinate-range findings, no duplicate-ID/zone findings, and no remaining malformed Hogger quote warning in that run.

These are **record-level issue counts** across curated and provisional records, not 64+220 distinct quests. Missing objective coordinates must be sourced rather than guessed. The fixes to Ashenvale require a follow-up workflow run.

## Full quest-record consistency pass — December 21

The static validator now examines **every loaded zone and provisional quest record**, rather than only duplicate IDs and elite classification. It cross-checks source quest names, quest level and minimum level, checks for malformed Lua quote escapes, identifies object-started quests (wanted signs/posters), validates coordinate ranges, and inventories missing **Get** and **Objective** metadata after all six pickup batches.

**Confirmed fixes:**
- Quest **92706 WANTED: Bruuz** starts from the **WANTED sign outside Ratchet bank**, not an NPC. Wowhead Forever confirms the starter is the WANTED gameobject (object 3972); the bank placement is described in the object's comments. The addon pickup description now identifies that object.
- Quest **176 WANTED: "Hogger"** contained double-escaped quotes that could break the Lua record. Corrected the actual Lua string to a single escaped quote on each side.
- The validator now checks for this invalid double-escaped quote pattern and reports object-starter quests for further research.

**Important unresolved findings:**
- The earlier validation run **50708163831** reported **239 missing pickup metadata** and **239 missing objective coordinates** across **all parsed records**, including provisional seeds. That run used an incorrectly escaped audit regex and **these two counts are not reliable**. The regex has since been corrected; do not quote those totals as current coverage.
- Quest **5147** uses the current Wowhead Forever display title **WANTED: Arnak Grimtotem**, whereas the upstream ForeverGuide QuestDB still has **Wanted - Arnak Grimtotem**. This is a **source title discrepancy**, not evidence that the addon title is wrong.
- Numerous quests still lack verified physical objective coordinates. The source QuestDB often supplies quest ID and starter NPC but not the physical objective waypoint. Do not invent coordinates or label approximate NPC spawns as Wowhead-verified.
- All newly identified object starters and mismatched level requirements should be reviewed from the next CI validation artifact. A passing CI run only confirms that the validator executed, not that the data is complete.

**Validation:** `python3 tools/validate_database.py --source-dir /path/to/ForeverGuide/Data`; inspect `VALIDATION_RESULTS.json` for per-quest issues.

### Quest pickup waypoint enrichment — December 20

- Added six `PickupBatch01.lua`–`PickupBatch06.lua` files, loaded after chain metadata and before `UI.lua`.
- Matched **122 zone quest records** to a **single source NPC starter with a spawn in the quest's source zone**, using `prezus/ForeverGuide/Data/QuestDB.lua` and `NpcDB.lua`. Each supplies starter name, map zone, and approximate NPC spawn coordinates when existing data is missing.
- **65 zone record rows did not satisfy this conservative match** (missing, ambiguous, or out-of-zone NPC starter). Existing manually curated giver/coordinates are retained. Gameobject starters and multi-zone quest pickups require further manual checking.
- The six generated files are **source-backed ForeverGuide enrichment, not individual Wowhead verification**. Wowhead Forever was separately checked for Test of Strength (1151) and WANTED: Arnak Grimtotem (5147). Do not label all 122 records Wowhead-verified.
- Quest-card clicks now pass the pickup zone to the map resolver, which searches Classic Kalimdor and Eastern Kingdoms zone map IDs; TomTom is used if available, with the Blizzard waypoint API as fallback.
- These changes need an in-game test on the WoW Forever client. The static database CI does not verify waypoint APIs, NPC positions, or every individual starter.

# Forever Elite Quests — Database Validation Report

## Status: structural repairs committed; targeted upstream checks completed; full source-level and in-game validation incomplete

This report distinguishes changes **actually made** from verification still required. Earlier zone-by-zone batches were **first-pass research**, not a full certified audit. In particular, `flags=8` in ForeverGuide is **not** evidence that a quest is officially marked Elite.

### Confirmed defects fixed

1. **Broken TOC path:** `ForeverEliteQuests.toc` loaded `Zones/UnGoroCrater.lua` but the committed file is `Zones/Un'GoroCrater.lua`. Corrected the TOC entry.
2. **Cross-zone data loss:** `ns.AddRecords` previously deduplicated by quest ID alone, dropping the second zone entry for multi-zone objectives (for example quest 4121, *Precarious Predicament*, in Blackrock Mountain and Burning Steppes). Deduplication now uses quest ID **and objective zone**.
3. **Misleading UI:** All displayed entries were labeled `Elite`, including unverified `eliteArea` candidates and `eliteNPC` entries that are merely conversations or delivery follow-ups. UI now differentiates **Elite-listed (allowlist)**, **Elite NPC encounter (candidate)** and **Elite-area candidate**. Missing level data is displayed as `?` rather than level 0.
4. **Duplicate allowlist entries:** Removed **six repeated lines** from `EliteOnly.lua` without changing the allowlist's set of IDs.
5. **No repeatable audit:** Added `tools/validate_database.py` to check TOC paths, repeated quest ID+zone pairs, missing fields, level metadata, allowlist coverage, prerequisite metadata and optionally quest ID/name presence in local ForeverGuide QuestDB.

### December 20 follow-up: source comparison and automation

- Fetched and parsed the public ForeverGuide QuestDB (6,163 quest entries) and NpcDB (7,373 NPC entries).
- Cross-checked 57 quest IDs from the most recent outdoor-zone batches against QuestDB: **all 57 IDs exist**. This does **not** prove that every name, NPC rank, spawn, objective, or quest type is correct.
- Confirmed source prerequisite shapes for selected quests, including `pregroup={202,205}` on Mai\'Zoth (206), `pregroup={188,193,197}` on Big Game Hunter (208), `pre={615,8553}` on Facing Negolash (618/8554), `pre={485}` on OOX-09/HL! (836), and `pregroup={98245,98246}` on Death to the Dragonmaw (98291).
- Corrected `Zones/BatchNextTwentyChains.lua` to preserve both Negolash source prerequisite IDs, add OOX-09/HL! and Bloodscalp Clan Heads prerequisites, and remove unsupported Twilight Council prerequisite assertions for 8332 and 8341. **Caution:** the UI chain graph still does not explicitly model AND/OR semantics of `pre` vs `pregroup`.
- Added `.github/workflows/validate-database.yml` to run the validator on pushes and PRs and upload its JSON report. **No workflow run was returned for the inspected commits**; therefore the automated test has not been verified as executing successfully. Check GitHub Actions settings and workflow run history.

### Expanded complete zone-file ID/name comparison (December 20)

- Compared **217 quest records** across the **41 loaded zone files** (including the later-loaded Durotar file) to ForeverGuide QuestDB. All **217 quest IDs exist** in the upstream database.
- Corrected **16 quest name strings** across eight zone files to match upstream quest titles while retaining separate quest IDs, faction variants and subzone notes. These included three Crown of Will stages, both faction versions of Final Death, both Last Barov and Araj\'s Scarab IDs, the alternate Negolash ID, and Durotar\'s Threat from Below.
- One additional comparison case, **WANTED: Hogger (176)**, uses escaped quotes in the upstream serialized string. A naive quoted-name regular expression truncates it; the quest ID is present and this is **not** evidence of a wrong quest name.
- Checked the **90 unique IDs** in `EliteOnly.lua` against upstream QuestDB; all 90 exist. **43 of these IDs carry `flags=8`** in that source, which is **not** proof of official Elite classification. Official Elite status remains unverified at the individual-ID level.
- GitHub Actions workflow is committed but has not returned an execution record via available workflow-run queries. **No successful CI run is claimed.**
- The 217-record check covers the zone-file quest records, **not** the separate `Candidates.lua`, `EliteIndexBatch.lua`, `WowheadElite.lua` datasets, seed entries without IDs in `Data.lua`, or a complete in-game objective/coordinate audit.

### Committed cleanup pass — December 20

- **44 redundant provisional research rows physically removed:** 6 from `Candidates.lua`, 38 from `EliteIndexBatch.lua`. These repeated the same quest ID and zone in earlier-loaded research files. No distinct ID+zone research entries were intentionally deleted.
- **Zone-specific records now load before research indexes:** moved `WowheadElite.lua`, `Candidates.lua`, and `EliteIndexBatch.lua` after all zone files in the TOC. A zone-specific record is now the preferred primary record for a duplicate ID+zone.
- **Duplicate merge now preserves useful missing metadata:** `Data.lua` supplements a zone record with missing level, minimum level, giver, pickup, and faction details from a later index record; it does not overwrite objective zone, subzone, coordinates, or classification.
- **178 zone records enriched with QuestDB level/minimum-level fields**, spanning 43 zone files. Values were read from `lvl` and `req` fields; no level values were guessed. Records already containing both values were left unchanged.
- This cleanup is **not** certification of elite rank, coordinates, or official quest type. The earlier 57 duplicate warnings and 153 missing-level warnings were measured before these commits. Refer to a newer workflow run for the updated counts; remaining duplicate research overlaps must be reviewed, not silently erased.

### Duplicate reconciliation — follow-up

- Removed 41 further provisional records from `WowheadElite.lua`, `Candidates.lua`, and `EliteIndexBatch.lua` whose quest IDs were already represented in detailed zone files.
- Removed two duplicated Hillsbrad objectives (541 and 547) from the older `ArathiHillsbrad.lua` file and preserved giver/pickup metadata in the dedicated `HillsbradFoothills.lua` records.
- **GitHub Actions run 50699825364 succeeded with no `duplicate_id_zone` findings.** This confirms the previous 42 duplicate groups are resolved according to the static ID+zone check; it does not certify the remaining records' physical objectives.
- Updated quest name handling to support escaped quotes and aligned quest 176's title with the upstream `WANTED: "Hogger"` spelling. A subsequent workflow run is needed to confirm the remaining mismatch is cleared.
- Still outstanding: 57 provisional elite-area classification reviews and 3 allowlist entries not matched to parsed zone records.

### Source-evidence candidate triage

- Cross-checked the **57** flagged provisional elite-area records against ForeverGuide QuestDB and NpcDB objective fields.
- **23** unsupported candidates deferred from the active outdoor quest list: **17** escort, placement, or reagent-turn-in quests without demonstrated elite combat, plus **6** quests whose explicitly linked kill targets have NPC `rank=0` in the source.
- Preserved all deferred quest IDs, names, evidence and reinstatement conditions in `DEFERRED_CANDIDATES.md`; the upstream data and existing chain metadata were not deleted.
- The other **34** originally flagged candidates remain provisional. They require direct objective target, outdoor spawn and/or official Elite flag evidence; this pass does **not** certify them.
- Resolved the **3** former `allowlist_without_zone_record` findings as legitimate chain-only metadata (695, 697, 646), rather than creating misleading outdoor combat records. The validator now separately reports `chain_only_allowlist_ids`.
- A successful GitHub Actions run is required to confirm final issue counts following these changes.

### Second candidate review pass

- Following the 23 initial deferrals, **five further records** were deferred: `3382`, `88857`, `96811`, `92591`, and `92592`. Their descriptions establish escorts, defense, or bone-pile item use but not a verified elite NPC or elite-heavy outdoor objective.
- **28 total records deferred** with source and rationale preserved in `DEFERRED_CANDIDATES.md`. Of the original 57 flagged records, **29 remain provisional** pending stronger NPC-rank, outdoor-spawn, or official-Elite evidence.
- Previous successful CI run **50700296337** confirmed 34 unverified-area findings and one quest-title mismatch before these five deferrals.
- Validator now prints exact name-mismatch details in the GitHub Actions log for targeted correction. Await a subsequent CI run for new totals.

### Data quality findings requiring additional evidence

- **Official Elite status:** The allowlist originates from earlier Forever quest-index research; not all entries have independently retained primary-source evidence. The UI intentionally calls them **Elite-listed**, not source-certified.
- **Physical objectives:** Many records have no `x/y` coordinates, and some older `EliteIndexBatch.lua` records explicitly state their zone is a *catalog category*, not a verified objective location. These must not be represented as geographically confirmed.
- **Over-inclusive candidates:** Some records are reagent turn-ins, dialogue quests, item deliveries, ordinary escorts, or quests with rank-unverified named enemies. They remain candidates and must be reviewed for actual outdoor elite relevance.
- **Prerequisite fidelity:** Several batch chain files use placeholders such as `Quest 1234`, and some source quests have `pregroup`, `breadcrumbs`, or alternate faction routes that are not faithfully modeled by a single `pre` link. The current chain graph is **not** certified complete.
- **Forever-only content:** Zephras Isle and other custom locations require a separate current Forever quest/NPC dataset. The public ForeverGuide QuestDB alone does not establish completeness.
- **Duplicates:** Repeated quest IDs across *different* objective zones may be valid. Duplicates within the *same* ID+zone should be audited for competing records and source quality.
- **In-game runtime:** No WoW Forever client was available for a live addon load, quest-log API test, or objective-coordinate inspection. A static code inspection is not a substitute for this.

### Running the validator

```bash
python3 tools/validate_database.py
python3 tools/validate_database.py --source-dir /path/to/ForeverGuide/Data
```

The script writes `VALIDATION_RESULTS.json` and exits nonzero if a referenced TOC file or required supplied upstream file is missing. Its counts are **not** a certification of objective rank or official Elite quest flags.

### Remaining work before calling the database fully validated

1. Verify GitHub Actions is enabled, run the new workflow or execute the validator in a checked-out repository against current ForeverGuide data, and resolve each finding.
2. Independently verify official Elite flags against Forever-specific quest sources, quest by quest.
3. Match actual `kill` targets to NPC ranks and outdoor spawn coordinates; classify combat vs dialogue vs delivery accurately.
4. Audit physical objective zones and coordinates for all records, including older research batches.
5. Rebuild chain groups from exact `pre`, `pregroup`, `breadcrumbs`, `next`, and faction alternatives.
6. Review custom Forever zones, especially Zephras Isle, against a dedicated current dataset.
7. Test the addon in the target WoW Forever client and confirm no Lua errors, broken quest lists, or map/pickup issues.

**Conclusion:** Structural defects were repaired, and repeatable validation tooling was committed. **A complete source-level and in-game database validation has not yet been performed**, so the database should still be considered provisional.
