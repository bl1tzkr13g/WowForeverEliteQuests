local _, ns = ...
-- WoW Forever Wowhead Type: Elite; objective in The Barrens.
-- Horde and Alliance have distinct quest IDs for the same encounter.
ns.AddRecords({
 {id=92706,level=20,min=15,name="WANTED: Bruuz",zone="The Barrens",subzone="Ratchet coast",questType="elite",giver="WANTED poster",pickup="WANTED sign outside Ratchet bank, The Barrens",pickupZone="The Barrens",gx=62.6,gy=37.5,x=65.1,y=39.1,turnin="Gazlowe",turninX=62.7,turninY=36.2,notes="Accept from the WANTED sign outside the Ratchet bank (approx. 62.6, 37.5); defeat elite shark Bruuz off the Ratchet coast (around 65.1, 39.1); turn in to Gazlowe (62.7, 36.2). Source: Wowhead Forever quest 92706."},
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
