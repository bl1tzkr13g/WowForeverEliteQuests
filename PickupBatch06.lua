local _,ns=...
-- ForeverGuide quest starter NPC spawns; Wowhead individual verification pending.
local p={
[3962]={giver="Linken",gx=44.7,gy=8.1,pickupZone="Un'Goro Crater"},
[4292]={giver="Torwa Pathfinder",gx=71.6,gy=76,pickupZone="Un'Goro Crater"},
[4301]={giver="Torwa Pathfinder",gx=71.6,gy=76,pickupZone="Un'Goro Crater"},
[5944]={giver="Highlord Taelan Fordring",gx=42,gy=14.8,pickupZone="Western Plaguelands"},
[5344]={giver="Weldon Barov",gx=43.5,gy=83.7,pickupZone="Western Plaguelands"},
[5803]={giver="Alchemist Arbington",gx=42.7,gy=83.8,pickupZone="Western Plaguelands"},
[6025]={giver="Kirsta Deepshadow",gx=51.9,gy=28.1,pickupZone="Western Plaguelands"},
[104]={giver="Captain Grayson",gx=30,gy=86,pickupZone="Westfall"},
[155]={giver="The Defias Traitor",gx=55.7,gy=47.5,pickupZone="Westfall"},
[296]={giver="Ormer Ironbraid",gx=38.2,gy=50.9,pickupZone="Wetlands"},
[98283]={giver="Rethiel the Greenwarden",gx=56.4,gy=40.4,pickupZone="Wetlands"},
[98291]={giver="Howin Kindfeather",gx=49.4,gy=42.1,pickupZone="Wetlands"},
[290]={giver="First Mate Fitzsimmons",gx=10.9,gy=59.6,pickupZone="Wetlands"},
[5054]={giver="Storm Shadowhoof",gx=61.9,gy=38.4,pickupZone="Winterspring"},
[5055]={giver="Storm Shadowhoof",gx=61.9,gy=38.4,pickupZone="Winterspring"},
[5056]={giver="Storm Shadowhoof",gx=61.9,gy=38.4,pickupZone="Winterspring"},
[5121]={giver="Donova Snowden",gx=31.3,gy=45.2,pickupZone="Winterspring"},
[99123]={giver="Pal'juh",gx=46.3,gy=78.6,pickupZone="Durotar"},
[99052]={giver="Orgnil Soulscar",gx=52.2,gy=43.2,pickupZone="Durotar"},
}
for _,r in ipairs(ns.records or {}) do local v=r.id and p[r.id];if v then if not r.giver or r.giver=="Unknown" then r.giver=v.giver end;if not r.gx or not r.gy then r.gx=v.gx;r.gy=v.gy;r.pickupZone=v.pickupZone;r.pickup=r.pickup or v.pickupZone end end end
