local _, ns = ...
-- Prerequisite groups for Felwood, Feralas, Hillsbrad and Loch Modan.
ns.chainSteps=ns.chainSteps or {}
local steps={
 {6162,"A Husband's Last Battle",{}},
 {2869,"Against the Hatecrest",{}},{2870,"Against Lord Shalzaru",{2869}},
 {2766,"Find OOX-22/FE!",{}},{2767,"Rescue OOX-22/FE!",{2766}},
 {2902,"Woodpaw Investigation",{}},{2903,"The Battle Plans",{2902}},{7731,"Stinglasher",{2903}},
 {7003,"Zapped Giants",{}},{7725,"Again With the Zapped Giants",{7003}},
 {92858,"WANTED: Ohk'zi",{}},{92878,"Lost for Words",{}},
 {527,"Battle of Hillsbrad I",{}},{528,"Battle of Hillsbrad II",{527}},
 {529,"Battle of Hillsbrad III",{528}},{532,"Battle of Hillsbrad IV",{529}},
 {539,"Battle of Hillsbrad V",{532}},{541,"Battle of Hillsbrad VI",{539}},
 {550,"Battle of Hillsbrad VII",{541}},
 {547,"Humbert's Sword",{}},{567,"Dangerous!",{}},
 {98059,"Hillsbrad's Hoard",{}},{98094,"Scout Support",{}},{98095,"Valuable Vantages",{98094}},
 {256,"WANTED: Chok'sul",{}},{257,"A Hunter's Boast",{}},
 {258,"A Hunter's Challenge",{257}},{271,"Vyrin's Revenge I",{258}},
 {531,"Vyrin's Revenge II",{271}},
 {86585,"Banner of the Fallen",{}},{86758,"Twisting the Knife",{}},
}
for _,v in ipairs(steps) do
 if not ns.chainSteps[v[1]] then ns.chainSteps[v[1]]={id=v[1],name=v[2],pre=v[3]} end
end
