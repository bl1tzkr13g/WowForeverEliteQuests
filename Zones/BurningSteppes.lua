local _, ns = ...
-- First-pass outdoor physical-objective audit; eliteArea entries are candidates pending validation.
ns.AddRecords({
 {id=4182,level=54,min=48,name="Dragonkin Menace",zone="Burning Steppes",subzone="Blackrock dragonkin territory",faction="Alliance",questType="eliteNPC",notes="Kill elite Black Dragonspawn, Black Wyrmkin, and Black Drake plus broodlings."},
 {id=3822,level=53,min=48,name="Krom'Grul",zone="Burning Steppes",subzone="Dreadmaul Rock — ogre caves",faction="Horde",questType="eliteArea",notes="Recover Sha'ni's Nose-Ring from Krom'Grul; requires 3821; target rank unverified."},
 {id=3824,level=53,min=48,name="Gor'tesh the Brute Lord",zone="Burning Steppes",subzone="Dreadmaul Rock — western ogre camp",faction="Alliance",questType="eliteArea",notes="Kill Gor'tesh; requires 3823. Subsequent head placement 3825 also outdoors."},
 {id=3825,level=53,min=48,name="Ogre Head On A Stick = Party",zone="Burning Steppes",subzone="Dreadmaul Rock summit",faction="Alliance",questType="eliteArea",notes="Place Gor'tesh's head on summit; requires 3824."},
 {id=4121,level=58,min=52,name="Precarious Predicament",zone="Burning Steppes",subzone="Blackrock stronghold — escort start",faction="Horde",questType="eliteArea",notes="Outdoor Burning Steppes segment of escort Grark Lorkrub; same quest ID also tracked in Blackrock Mountain; do not double-count globally."},
})
