local _, ns = ...
-- Durotar: first zone-specific research pass, levels 1-60 scope.
-- Records are quest-ID-backed from Forever quest records. Objective positions are
-- omitted where the exact coordinates have not been independently established.
ns.AddRecords({
 {id=96876,name="Ukor's Lost Pack",level=8,min=5,zone="Durotar",
  subzone="Southern Durotar — Ukor's lost pack",
  giver="Lost Pack (item pickup)",pickup="Southern Durotar; precise item spawn unverified",
  notes="Return the found pack to Ukor at 52.1, 68.3. This quest is listed as elite in the public Forever quest index.",
  source="Forever QuestDB; elite listing"},
 {id=99052,name="Threat from Below (final step)",level=12,min=10,zone="Durotar",
  subzone="Northern Coast — Sea Giant",
  giver="Orgnil Soulscar",pickup="Razor Hill",gx=52.2,gy=43.2,
  prereq="Threat from Below (99049, 99051); preceding quest 99048",
  notes="Defeat the sea giant along the north coast. Precise objective coordinates unverified.",
  source="Forever QuestDB; elite listing"},
})
