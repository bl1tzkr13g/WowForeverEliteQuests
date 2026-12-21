local _, ns = ...
-- First-pass outdoor physical-objective audit; eliteArea entries are candidates pending validation.
ns.AddRecords({
 {id=717,level=50,min=40,name="Tremors of the Earth",zone="Badlands",subzone="Pillars of the Earth",faction="Alliance",questType="eliteNPC",notes="Release and defeat Blacklash and Hematus (both rank-1 outdoor elites); requires 718 -> 732."},
 {id=793,level=50,min=40,name="Broken Alliances",zone="Badlands",subzone="Pillars of the Earth",faction="Horde",questType="eliteNPC",notes="Release and defeat Blacklash and Hematus; requires 782."},
 {id=762,level=44,min=35,name="An Ambassador of Evil",zone="Badlands",subzone="Angor Fortress",faction="Alliance",questType="eliteNPC",notes="Kill Ambassador Infernus (rank-1 elite); prior letter chain ends with 726."},
 {id=778,level=45,min=35,name="This Is Going to Be Hard",zone="Badlands",subzone="Lotwil's elemental test",faction="Both",questType="eliteArea",notes="Summoned Fam'retor Guardian; requires 734 -> 777; rank not independently confirmed."},
 {id=78830,level=40,min=26,name="Terror of the Desert Skies",zone="Badlands",subzone="Gharrik hunting grounds",faction="Both",questType="eliteArea",notes="Forever hunter quest to recover Crimson Trophy Quill from Gharrik; requires 78823; rank unverified."},
})
