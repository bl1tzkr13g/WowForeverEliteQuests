local _, ns = ...
-- WoW Forever Wowhead Type: Elite; objective in The Barrens.
-- Horde and Alliance have distinct quest IDs for the same encounter.
ns.AddRecords({
 {id=92706,level=20,min=15,name="WANTED: Bruuz",zone="The Barrens",subzone="Ratchet coast",questType="eliteNPC",notes="Forever quest to recover dorsal fin from elite Bruuz (209797)."},
 {id=873,level=27,min=10,name="Isha Awak",zone="The Barrens",subzone="Northwatch coast",questType="eliteArea",notes="Kill Isha Awak; requires Mahren Skyseer (874); rank unverified."},
 {id=852,level=19,min=11,name="Hezrul Bloodmark",zone="The Barrens",subzone="Centaur camps",questType="eliteArea",notes="Kill Hezrul; requires Verog the Dervish (851); rank unverified."},

 {id=97003,name="Chol'aruk the Ravener",level=21,min=15,zone="The Barrens",
  subzone="Thorn Hill — Chol'aruk's cave",x=58.2,y=24.9,
  giver="Gur'ak",pickup="North of the Crossroads",gx=52.7,gy=29.1,
  faction="Horde",source="Wowhead Forever Type: Elite / ForeverGuide QuestDB",
  notes="Cave entrance near 58.2, 24.9. Elite quilboar guard the cave; kill Chol'aruk and return his head."},
 {id=97005,name="Chol'aruk the Ravener",level=21,min=15,zone="The Barrens",
  subzone="Thorn Hill — Chol'aruk's cave",x=58.2,y=24.9,
  giver="Bainham",pickup="The Barrens",gx=61.9,gy=39.4,
  faction="Alliance",source="Wowhead Forever Type: Elite / ForeverGuide QuestDB",
  notes="Cave entrance near 58.2, 24.9. Elite quilboar guard the cave; kill Chol'aruk and return his head."},
})
