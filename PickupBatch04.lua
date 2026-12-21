local _,ns=...
-- ForeverGuide quest starter NPC spawns; Wowhead individual verification pending.
local p={
[8736]={giver="Keeper Remulos",gx=36.2,gy=41.8,pickupZone="Moonglade"},
[92446]={giver="Zet'gan",gx=13.8,gy=54.8,pickupZone="Mount Hyjal"},
[96261]={giver="Muln Earthfury",gx=33.4,gy=22.6,pickupZone="Mulgore"},
[96130]={giver="Yaw Sharpmane",gx=46.9,gy=59.7,pickupZone="Mulgore"},
[765]={giver="Morin Cloudstalker",gx=54.8,gy=64.3,pickupZone="Mulgore"},
[19]={giver="Marshal Marris",gx=28.4,gy=49,pickupZone="Redridge Mountains"},
[3372]={giver="Dying Archaeologist",gx=41.1,gy=25.6,pickupZone="Searing Gorge"},
[3566]={giver="Dying Archaeologist",gx=41.1,gy=25.6,pickupZone="Searing Gorge"},
[8315]={giver="Geologist Larksbane",gx=49.7,gy=37.5,pickupZone="Silithus"},
[8321]={giver="Huum Wildmane",gx=48.6,gy=37.9,pickupZone="Silithus"},
[1126]={giver="Layo Starstrike",gx=81.9,gy=18.9,pickupZone="Silithus"},
[1096]={giver="Ziz Fizziks",gx=59,gy=62.6,pickupZone="Stonetalon Mountains"},
[1088]={giver="Braelyn Firehand",gx=45.9,gy=60.4,pickupZone="Stonetalon Mountains"},
[1093]={giver="Ziz Fizziks",gx=59,gy=62.6,pickupZone="Stonetalon Mountains"},
}
for _,r in ipairs(ns.records or {}) do local v=r.id and p[r.id];if v then if not r.giver or r.giver=="Unknown" then r.giver=v.giver end;if not r.gx or not r.gy then r.gx=v.gx;r.gy=v.gy;r.pickupZone=v.pickupZone;r.pickup=r.pickup or v.pickupZone end end end
