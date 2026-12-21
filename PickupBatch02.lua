local _,ns=...
-- ForeverGuide quest starter NPC spawns; Wowhead individual verification pending.
local p={
[81919]={giver="Bloodmage Lynnore",gx=50.6,gy=14.3,pickupZone="Blasted Lands"},
[4182]={giver="Helendis Riverhorn",gx=85.8,gy=69,pickupZone="Burning Steppes"},
[3822]={giver="Sha'ni Proudtusk",gx=80,gy=45.4,pickupZone="Burning Steppes"},
[3824]={giver="Oralius",gx=84.6,gy=68.7,pickupZone="Burning Steppes"},
[3825]={giver="Oralius",gx=84.6,gy=68.7,pickupZone="Burning Steppes"},
[1143]={giver="Balthule Shadowstrike",gx=55,gy=24.9,pickupZone="Darkshore"},
[731]={giver="Prospector Remtravel",gx=35.7,gy=83.7,pickupZone="Darkshore"},
[945]={giver="Therylune",gx=38.6,gy=87.3,pickupZone="Darkshore"},
[87760]={giver="Gwennyth Bly'Leggonde",gx=36.6,gy=45.6,pickupZone="Darkshore"},
[1380]={giver="Uthek the Wise",gx=36.2,gy=79.3,pickupZone="Desolace"},
[1381]={giver="Warug",gx=75,gy=68.2,pickupZone="Desolace"},
[96222]={giver="Umarak",gx=43.5,gy=79,pickupZone="Desolace"},
[1488]={giver="Takata Steelblade",gx=52.6,gy=54.4,pickupZone="Desolace"},
[55]={giver="Sven Yorgen",gx=7.8,gy=34.1,pickupZone="Duskwood"},
[228]={giver="Commander Althea Ebonlocke",gx=73.5,gy=46.8,pickupZone="Duskwood"},
[253]={giver="Lord Ello Ebonlocke",gx=71.9,gy=46.4,pickupZone="Duskwood"},
}
for _,r in ipairs(ns.records or {}) do local v=r.id and p[r.id];if v then if not r.giver or r.giver=="Unknown" then r.giver=v.giver end;if not r.gx or not r.gy then r.gx=v.gx;r.gy=v.gy;r.pickupZone=v.pickupZone;r.pickup=r.pickup or v.pickupZone end end end
