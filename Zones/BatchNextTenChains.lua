local _, ns = ...
-- Prerequisites for the ten-location batch. One chain group can have multiple faction variants.
ns.chainSteps=ns.chainSteps or {}
local steps={
 {1374,"Khan Jehn",{}},{1380,"Khan Hratha (Gelkis)",{1374}},
 {1375,"Khan Shaka",{}},{1381,"Khan Hratha (Magram)",{1375}},
 {96222,"Khan Hratha (Forever)",{}},
 {1480,"The Corrupter I",{}},{1481,"The Corrupter II",{1480}},
 {1482,"The Corrupter III",{1481}},{1484,"The Corrupter IV",{1482}},
 {1488,"The Corrupter V",{1484}},
 {5821,"Bodyguard for Hire",{}},{6132,"Get Me Out of Here!",{}},
 {314,"Protecting the Herd",{}},{98326,"Frosthowl",{}},
 {99159,"Finding Warmth",{}},{99160,"Rime's Wrath I",{99159}},
 {99161,"Rime's Wrath II",{99160}},
 {99048,"A Missing Hand",{}},{99049,"Threat from Below I",{99048}},
 {99051,"Threat from Below II",{99049}},{99052,"Threat from Below III",{99051}},
 {99123,"Lost in the Shadows",{}},{96876,"Ukor's Lost Pack",{}},
 {96877,"Halikor's Hoof",{}},{97281,"A Simmering Storm",{}},
 {97282,"Stormy Potential",{97281}},
 {325,"Armed and Ready",{}},{55,"Morbent Fel",{325}},
 {227,"Morgan Ladimore",{}},{228,"Mor'Ladim",{227}},
 {229,"The Daughter Who Lived",{228}},
 {251,"Translate Abercrombie's Note",{}},{252,"Translation to Ello",{251}},
 {253,"Bride of the Embalmer",{252}},
 {81742,"Duskwood Mission XIII",{}},{81743,"Duskwood Mission XIV",{}},
 {81744,"Duskwood Mission XV",{}},
 {1172,"The Brood of Onyxia (previous step)",{}},
 {1173,"Challenge Overlord Mok'Morokk",{1172}},
 {6569,"Emberstrife prerequisite",{}},{6570,"Emberstrife",{6569}},
 {95284,"The Elite of the Elite",{}},{95285,"Right Place, Wrong Time",{95284}},
 {6145,"The Crimson Courier",{}},{6146,"Nathanos' Ruse",{6145}},
 {6147,"Return to Nathanos",{6146}},{6148,"The Scarlet Oracle, Demetria",{6147}},
 {6186,"Alliance Nathanos prerequisite",{}},{6187,"Order Must Be Restored",{6186}},
 {6135,"Duskwing, Oh How I Hate Thee...",{}},
 {6136,"The Corpulent One",{}},
 {5941,"Return to Chromie",{}},{5721,"The Battle of Darrowshire",{5941}},
 {6041,"When Smokey Sings, I Get Violent",{}},
 {176,"WANTED: Hogger",{}},{91740,"Croaky's Head",{}},{91746,"Elmpaw's Head",{}},
}
for _,v in ipairs(steps) do
 if not ns.chainSteps[v[1]] then
  ns.chainSteps[v[1]]={id=v[1],name=v[2],pre=v[3]}
 end
end
