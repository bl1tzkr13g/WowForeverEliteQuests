local _,ns=...
-- ForeverGuide quest starter NPC spawns; Wowhead individual verification pending.
local p={
[1173]={giver="Overlord Mok'Morokk",gx=36.3,gy=31.4,pickupZone="Dustwallow Marsh"},
[95284]={giver="Nazeer Bloodpike",gx=35.2,gy=30.7,pickupZone="Dustwallow Marsh"},
[95285]={giver="Sergeant Ulka",gx=70.3,gy=18.9,pickupZone="Dustwallow Marsh"},
[6148]={giver="Nathanos Blightcaller",gx=22.2,gy=63.5,pickupZone="Eastern Plaguelands"},
[6135]={giver="Nathanos Blightcaller",gx=22.2,gy=63.5,pickupZone="Eastern Plaguelands"},
[6136]={giver="Nathanos Blightcaller",gx=22.2,gy=63.5,pickupZone="Eastern Plaguelands"},
[6041]={giver="Smokey LaRue",gx=70.9,gy=48.4,pickupZone="Eastern Plaguelands"},
[6162]={giver="Dreka'Sur",gx=34.8,gy=52.7,pickupZone="Felwood"},
[2870]={giver="Latronicus Moonspear",gx=30.4,gy=46.2,pickupZone="Feralas"},
[7003]={giver="Zorbin Fandazzle",gx=44.8,gy=43.4,pickupZone="Feralas"},
[7731]={giver="Hadoken Swiftstrider",gx=74.9,gy=42.5,pickupZone="Feralas"},
[92878]={giver="Blaise Montgomery",gx=74.9,gy=44,pickupZone="Feralas"},
[541]={giver="High Executor Darthalia",gx=62.3,gy=20.5,pickupZone="Hillsbrad Foothills"},
[547]={giver="Deathguard Humbert",gx=62.8,gy=20.2,pickupZone="Hillsbrad Foothills"},
[271]={giver="Vyrin Swiftwind",gx=81.7,gy=64.1,pickupZone="Loch Modan"},
[531]={giver="Daryl the Youngling",gx=83.5,gy=65.5,pickupZone="Loch Modan"},
[86758]={giver="Marek Ironheart",gx=81.8,gy=61.7,pickupZone="Loch Modan"},
}
for _,r in ipairs(ns.records or {}) do local v=r.id and p[r.id];if v then if not r.giver or r.giver=="Unknown" then r.giver=v.giver end;if not r.gx or not r.gy then r.gx=v.gx;r.gy=v.gy;r.pickupZone=v.pickupZone;r.pickup=r.pickup or v.pickupZone end end end
