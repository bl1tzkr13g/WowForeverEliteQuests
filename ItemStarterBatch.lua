local _,ns=...
-- Item-started quests: QuestDB sitem/srcitem or quest item matched to ForeverGuide ItemDB NPC drop.
-- These are NOT NPC quest givers. Coordinates show a sampled source NPC spawn, not a fixed starter.
local p={
 [92707]={giver="Item-started: Goliath's Wristguards (from Witherbark Goliath)",pickupZone="Arathi Highlands",gx=66.9,gy=81.2,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [98028]={giver="Item-started: Clouded Water Globe (from Baron Marinous)",pickupZone="Darkshore",gx=59.2,gy=22.8,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [91740]={giver="Item-started: Croaky's Head (from Croaky)",pickupZone="Elwynn Forest",gx=71.4,gy=79.1,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [91746]={giver="Item-started: Elmpaw's Head (from Elmpaw)",pickupZone="Elwynn Forest",gx=68.7,gy=50.4,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [96877]={giver="Item-started: Halikor's Hoof (from Halikor)",pickupZone="Durotar",gx=43.4,gy=23.8,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [97281]={giver="Item-started: Dull Storm Orb (from Dustwind enemies)",pickupZone="Durotar",gx=51.6,gy=21.7,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [96876]={giver="Item-started: Ukor's Lost Pack (from Ukorsbane)",pickupZone="Durotar",gx=49.2,gy=56.9,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [95935]={giver="Item-started: Head of Scaldaron (from Scaldaron)",pickupZone="Riverglades",gx=29.3,gy=70.6,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [95936]={giver="Item-started: Head of Scaldaron (from Scaldaron)",pickupZone="Riverglades",gx=29.3,gy=70.6,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [97821]={giver="Item-started: Mirage Mirror (from Malevolent Mirage)",pickupZone="Badlands",gx=4.8,gy=44.5,sample=true,note="Waypoint is one recorded mob spawn, not a fixed quest giver; the item starts the quest."},
 [1100]={giver="Henrig Lonebrow's Journal (read item)",pickupZone="Thousand Needles",gx=30.7,gy=24.4,sample=false,note="Collect Henrig Lonebrow's Journal from the journal object at 30.7, 24.4; use the item to start the quest."},
}
for _,r in ipairs(ns.records or {}) do
 local v=r.id and p[r.id]
 if v then
  r.giver=v.giver
  r.pickupZone=v.pickupZone
  r.pickup=v.pickupZone
  if v.gx and v.gy then r.gx,r.gy=v.gx,v.gy end
  r.pickupAlternates=v.note
  r.itemStarted=true
 end
end
