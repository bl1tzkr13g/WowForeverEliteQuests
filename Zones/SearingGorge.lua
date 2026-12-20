local _, ns = ...
-- Outdoor physical objectives; eliteArea candidates require rank/encounter validation.
ns.AddRecords({
 {id=3372,name="Release Them",zone="Searing Gorge",subzone="Twilight's Hammer ritual site",questType="eliteArea",notes="Recover artifact guarded by elite Twilight Idolaters; prerequisite 3371."},
 {id=3566,name="Rise, Obsidion!",zone="Searing Gorge",subzone="Searing Gorge — Lathoric and Obsidion",questType="eliteNPC",notes="Kill elite Lathoric the Black and Obsidion; prerequisite Release Them (3372)."},
 {id=7701,name="WANTED: Overseer Maltorius",zone="Searing Gorge",subzone="Slag Pit",questType="eliteNPC",notes="Kill elite Overseer Maltorius in Slag Pit."},
 {id=3367,name="Suntara Stones",zone="Searing Gorge",subzone="Searing Gorge — Dorius escort route",questType="eliteArea",notes="Outdoor escort of Dorius; follows with 3368. Attackers' rank unverified."},
 {id=3181,name="The Horn of the Beast",zone="Searing Gorge",subzone="Searing Gorge — Margol the Rager",questType="eliteNPC",notes="Item-start follow-up after elite Margol the Rager; delivery objective itself outside zone, retain only as related encounter chain."},
})
