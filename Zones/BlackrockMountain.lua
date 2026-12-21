local _, ns = ...
-- First-pass outdoor physical-objective audit; eliteArea entries are candidates pending validation.
ns.AddRecords({
 {id=3906,level=52,min=48,name="Disharmony of Flame",zone="Blackrock Mountain",subzone="Blackrock quarry",faction="Horde",questType="eliteArea",notes="Slay Overmaster Pyron in the outdoor quarry; NPC elite rank not independently verified."},
 {id=4262,level=52,min=48,name="Overmaster Pyron",zone="Blackrock Mountain",subzone="Blackrock quarry",faction="Alliance",questType="eliteArea",notes="Alliance counterpart: kill Pyron outside the Blackrock Depths entrance; excludes instance objectives."},
 {id=4121,level=58,min=52,name="Precarious Predicament",zone="Blackrock Mountain",subzone="Blackrock Mountain passage",faction="Horde",questType="eliteArea",notes="Outdoor escort of captive Grark Lorkrub through Burning Steppes and Blackrock Mountain; requires 4122. Only outdoor passage is included."},
})
