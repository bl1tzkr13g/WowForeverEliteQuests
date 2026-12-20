local _, ns = ...
-- First-pass physical outdoor objective audit. Elite-NPC contact is not necessarily combat.
ns.AddRecords({
 {id=1173,name="Challenge Overlord Mok'Morokk",zone="Dustwallow Marsh",subzone="Brackenwall Village",questType="eliteNPC",notes="Defeat rank-1 elite Overlord Mok'Morokk outdoors; prerequisite Onyxia brood chain ending 1172."},
 {id=6570,name="Emberstrife",zone="Dustwallow Marsh",subzone="Wyrmbog — Emberstrife's Den",questType="eliteNPC",notes="Speak with rank-1 elite Emberstrife in den; this is a dialogue quest, not a kill; prerequisite 6569."},
 {id=95284,name="The Elite of the Elite",zone="Dustwallow Marsh",subzone="Alcaz Isle — Kor'kron search",questType="eliteNPC",notes="Forever quest to locate elite Sergeant Ulka; NPC rank 1, but no kill objective; followed by 95285."},
 {id=95285,name="Right Place, Wrong Time",zone="Dustwallow Marsh",subzone="Alcaz Isle — Sergeant Ulka",questType="eliteNPC",notes="Talk to rank-1 elite Sergeant Ulka; prerequisite 95284; dialogue quest, not elite combat."},
})
