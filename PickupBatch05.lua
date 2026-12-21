local _,ns=...
-- ForeverGuide quest starter NPC spawns; Wowhead individual verification pending.
local p={
[206]={giver="Brother Nimetz",gx=37.8,gy=3.6,pickupZone="Stranglethorn Vale"},
[208]={giver="Hemet Nesingwary",gx=35.7,gy=10.8,pickupZone="Stranglethorn Vale"},
[8554]={giver="Sprogger",gx=26.7,gy=73.6,pickupZone="Stranglethorn Vale"},
[584]={giver="Nimboya",gx=32.2,gy=27.7,pickupZone="Stranglethorn Vale"},
[348]={giver="Fin Fizracket",gx=27.6,gy=76.7,pickupZone="Stranglethorn Vale"},
[2623]={giver="Bengor",gx=45,gy=57.4,pickupZone="Swamp of Sorrows"},
[2499]={giver="Denalan",gx=60.9,gy=68.5,pickupZone="Teldrassil"},
[7845]={giver="Primal Torntusk",gx=78.2,gy=81.2,pickupZone="The Hinterlands"},
[2994]={giver="Gryphon Master Talonaxe",gx=9.8,gy=44.5,pickupZone="The Hinterlands"},
[1151]={giver="Dorn Plainstalker",gx=54,gy=41.5,pickupZone="Thousand Needles"},
}
for _,r in ipairs(ns.records or {}) do local v=r.id and p[r.id];if v then if not r.giver or r.giver=="Unknown" then r.giver=v.giver end;if not r.gx or not r.gy then r.gx=v.gx;r.gy=v.gy;r.pickupZone=v.pickupZone;r.pickup=r.pickup or v.pickupZone end end end
