local _, ns = ...
ns.chainSteps=ns.chainSteps or {}
local steps={
 {8734,"Nightmare chain prerequisite",{}},{8735,"The Nightmare's Corruption",{8734}},{8736,"The Nightmare Manifests",{8735}},
 {92609,"Feathers in Flight",{}},{92446,"Head Scratcher",{92609}},
 {92591,"Final Death (Alliance)",{}},{92592,"Final Death (Horde)",{}},
 {96259,"Defending the Dead",{}},{96261,"The Broodmother",{96259}},
 {757,"Rite of Strength",{}},{96130,"Chakuyak",{757}},
 {751,"The Ravaged Caravan",{}},{765,"Supervisor Fizsprocket",{751}},
 {20,"Blackrock Menace",{}},{98387,"Blackrock Blockade",{}},
 {19,"Tharil'zun",{}},{169,"WANTED: Gath'Ilzogg",{}},
 {180,"WANTED: Lieutenant Fangore",{}},
 {248,"Looking Further",{}},{249,"Morganth",{248}},
 {95999,"WANTED: Incinerator Gar'im",{}},
 {3371,"Dwarven Justice",{}},{3372,"Release Them",{3371}},
 {3566,"Rise, Obsidion!",{3372}},
 {7701,"WANTED: Overseer Maltorius",{}},
 {3367,"Suntara Stones I",{}},{3368,"Suntara Stones II",{3367}},
}
for _,v in ipairs(steps) do
 if not ns.chainSteps[v[1]] then ns.chainSteps[v[1]]={id=v[1],name=v[2],pre=v[3]} end
end
