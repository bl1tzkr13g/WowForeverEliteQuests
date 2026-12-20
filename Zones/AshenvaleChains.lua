local _, ns = ...
ns.chainSteps = ns.chainSteps or {}
local steps = {
 {1007,"The Ancient Statuette",{}},{1009,"Ruuzel",{1007}},
 {1011,"Forsaken Diseases",{}},{1012,"Insane Druids",{1011}},
 {1016,"Elemental Bracers",{}},{1017,"Mage Summoner",{1016}},
 {1021,"Vile Satyr! Dryads in Danger!",{}},{1031,"The Branch of Cenarius",{1021}},
 {1010,"Bathran's Hair",{}},{1020,"Orendil's Cure",{1010}},
 {1033,"Elune's Tear",{1020}},{1034,"The Ruins of Stardust",{1033}},
 {1035,"Fallen Sky Lake",{1034}},
 {216,"Between a Rock and a Thistlefur",{}},{6621,"King of the Foulweald",{216}},
 {6641,"Vorsha the Lasher",{}},
}
for _,step in ipairs(steps) do
 local id,name,pre=step[1],step[2],step[3]
 ns.chainSteps[id]={id=id,name=name,pre=pre}
end
