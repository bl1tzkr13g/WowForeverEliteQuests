local _, ns = ...
-- Ashenvale: outdoor objectives only. Quest giver locations are separate metadata.
-- Rank-1 Emeraldon NPCs and Phantim are outdoor elites but no verified
-- quest objectives for them were found in the inspected ForeverGuide QuestDB.
ns.AddRecords({
 {id=1009,name="Ruuzel",level=25,min=20,zone="Ashenvale",subzone="Zoram Strand — naga camps",
  giver="Talen",pickup="Zoram Strand, Ashenvale",faction="Alliance",questType="eliteArea",
  notes="Retrieve the Ring of Zoram from Ruuzel in the hostile naga camp. Requires The Ancient Statuette (1007); exact objective coordinates need validation."},
 {id=1012,name="Insane Druids",level=32,min=24,zone="Ashenvale",subzone="The Dor'Danil Barrow Den",
  giver="Kayneth Stillwind",pickup="Forest Song, Ashenvale",faction="Alliance",questType="eliteArea",
  notes="Kill Taneel Darkwood, Uthil Mooncall, and Mavoris Cloudsbreak in the hostile barrow den. Requires Forsaken Diseases (1011)."},
 {id=1017,name="Mage Summoner",level=25,min=20,zone="Ashenvale",subzone="Fallen Sky Lake — satyr territory",
  giver="Sentinel Velene Starstrike",pickup="Silverwing Outpost, Ashenvale",faction="Alliance",questType="eliteArea",
  notes="Kill Sarilus Foulborne and retrieve his head. Requires Elemental Bracers (1016). Objective subzone requires in-game validation."},
 {id=1031,name="The Branch of Cenarius",level=32,min=26,zone="Ashenvale",subzone="Xavian — satyr encampment",
  giver="Illiyana",pickup="Shrine of Aessina, Ashenvale",faction="Alliance",questType="eliteArea",
  notes="Kill Geltharis and return the Branch of Cenarius. Requires Vile Satyr! Dryads in Danger! (1021)."},
 {id=1035,name="Fallen Sky Lake",level=30,min=20,zone="Ashenvale",subzone="Fallen Sky Lake",
  giver="Pelturas Whitemoon",pickup="Astranaar, Ashenvale",faction="Alliance",questType="eliteArea",
  notes="Recover Fallen Moonstone from Shadethicket Oracle in hostile territory. Requires Orendil's Cure, Elune's Tear and The Ruins of Stardust (1020 -> 1033 -> 1034)."},
 {id=6621,name="King of the Foulweald",level=26,min=21,zone="Ashenvale",subzone="Foulweald furbolg village",
  giver="Karang Amakkar",pickup="Splintertree Post, Ashenvale",faction="Horde",questType="eliteArea",
  notes="Plant Karang's Banner on the Foulweald Totem Mound and defend it from furbolgs. Requires Between a Rock and a Thistlefur (216)."},
 {id=6641,name="Vorsha the Lasher",level=23,min=20,zone="Ashenvale",subzone="Zoram Strand — brazier",
  giver="Muglash",pickup="Zoram Strand, Ashenvale",faction="Horde",questType="eliteArea",
  notes="Escort Muglash and defend him after lighting the brazier; named hostile encounter. Elite rank not independently verified."},
})
