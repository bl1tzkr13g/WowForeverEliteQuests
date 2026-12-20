local _, ns = ...
ns.chainSteps=ns.chainSteps or {}
local steps={
 {2743,"The Cover of Darkness",{}},{2744,"The Demon Hunter",{2743}},
 {3141,"Loramus",{2744}},{3508,"Breaking the Ward",{3141}},
 {3509,"The Name of the Beast (Arkkoroc)",{3508}},
 {3510,"The Name of the Beast (Hetaera)",{3509}},
 {8728,"The Good News and The Bad News",{}},{8729,"The Wrath of Neptulon",{8728}},
 {88807,"Slay the Spitelash",{}},{88809,"Preserving Eldarath",{88807}},
 {88812,"Reclaiming Ravencrest",{88807}},{88813,"The Head of the Serpent",{88809,88812}},
 {3504,"Betrayed (introduction)",{}},{3505,"Betrayed (camp)",{3504}},
 {91497,"Seals of the Sin'dorei",{3505}},{91500,"An Explosive Gambit",{91497}},
 {3382,"A Crew Under Fire",{}},{88857,"Saving a Sentinel",{}},
 {89015,"Deadliest Catch (Alliance)",{}},{91611,"Deadliest Catch (Horde)",{}},
}
for _,v in ipairs(steps) do ns.chainSteps[v[1]]={id=v[1],name=v[2],pre=v[3]} end
