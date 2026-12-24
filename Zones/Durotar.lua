local _, ns = ...
-- Durotar: first zone-specific research pass, levels 1-60 scope.
-- Records are quest-ID-backed from Forever quest records. Objective positions are
-- omitted where the exact coordinates have not been independently established.
ns.AddRecords({
 {id=99123,level=8,min=4,name="Lost in the Shadows",zone="Durotar",subzone="Kolkar Crag",questType="eliteArea",notes="Forever outdoor escort of Pal'juh out of Kolkar Crag; objective around 51.41,79.29. Encounter rank not verified."},
 {id=96877,level=12,min=6,name="Halikor's Hoof",zone="Durotar",subzone="Thunder Ridge",questType="eliteNPC",notes="Forever item-start follow-up from elite Halikor (NPC 266852); the quest is a delivery to Orgrimmar, not itself a kill objective. Retain only as elite encounter follow-up."},
 {id=97281,level=11,min=7,name="A Simmering Storm",zone="Durotar",subzone="Drygulch Ravine",questType="eliteArea",notes="Forever item-start quest in stormy Drygulch Ravine; prerequisite to Stormy Potential (97282); rank not verified."},
 {id=96876,name="Ukor's Lost Pack",level=8,min=5,zone="Durotar",
  subzone="Southern Durotar — Ukor's lost pack",
  giver="Lost Pack (item pickup)",pickup="Southern Durotar; precise item spawn unverified",pickupZone="Durotar",faction="Horde",
  notes="Return the found pack to Ukor at 52.1, 68.3. This quest is listed as elite in the public Forever quest index.",
  source="Forever QuestDB; elite listing"},
 {id=99052,name="Threat from Below",level=11,min=8,zone="Durotar",
  subzone="Northern Coast — Sea Giant",
  giver="Orgnil Soulscar",pickup="Razor Hill",pickupZone="Durotar",faction="Horde",gx=52.2,gy=43.2,
  prereq="Threat from Below (99049, 99051); preceding quest 99048",
  notes="Defeat the sea giant along the north coast. Precise objective coordinates unverified.",
  source="Forever QuestDB; elite listing"},
})
