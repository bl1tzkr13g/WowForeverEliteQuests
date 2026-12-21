local _,ns=...
-- Supplementary verified NPC starters, matched by QuestDB snpc to NpcDB starts[] and spawn.
-- Never overwrite an already-curated pickup; object starters are loaded afterward.
local p={
 [314]={giver="Rudra Amberstill",gx=63.1,gy=49.9,pickupZone="Dun Morogh"},
 [98326]={giver="Gretta Ganter",gx=31.5,gy=44.7,pickupZone="Dun Morogh"},
 [99161]={giver="Father Gavin",gx=57.7,gy=44.9,pickupZone="Dun Morogh"},
 [530]={giver="Raleigh Andrean",gx=62,gy=42.8,pickupZone="Undercity"},
 [500]={giver="Marshal Redpath",gx=49.5,gy=58.7,pickupZone="Hillsbrad Foothills"},
 [504]={giver="Marshal Redpath",gx=49.5,gy=58.7,pickupZone="Hillsbrad Foothills"},
 [523]={giver="Magistrate Henry Maleb",gx=48.1,gy=59.1,pickupZone="Hillsbrad Foothills"},
 [537]={giver="Magistrate Henry Maleb",gx=48.1,gy=59.1,pickupZone="Hillsbrad Foothills"},
 [96782]={giver="Myrokos Silentform",gx=84.9,gy=80.4,pickupZone="Alterac Mountains"},
 [8729]={giver="Narain Soothfancy",gx=65.2,gy=18.6,pickupZone="Tanaris"},
 [762]={giver="Historian Karnik",gx=77.5,gy=11.8,pickupZone="Ironforge"},
 [78830]={giver="Hemet Nesingwary",gx=35.7,gy=10.8,pickupZone="Stranglethorn Vale"},
 [3906]={giver="Thunderheart",gx=3.3,gy=48.3,pickupZone="Badlands"},
 [4262]={giver="Jalinda Sprig",gx=85.4,gy=70.1,pickupZone="Burning Steppes"},
 [4121]={giver="Grark Lorkrub",gx=40.2,gy=34.2,pickupZone="Burning Steppes"},
 [3627]={giver="Fallen Hero of the Horde",gx=34.3,gy=66.1,pickupZone="Swamp of Sorrows"},
 [3628]={giver="Fallen Hero of the Horde",gx=34.3,gy=66.1,pickupZone="Swamp of Sorrows"},
 [91548]={giver="Zevrost",gx=48.5,gy=45.4,pickupZone="Orgrimmar"},
 [2681]={giver="Fallen Hero of the Horde",gx=34.3,gy=66.1,pickupZone="Swamp of Sorrows"},
 [6570]={giver="Myranda the Hag",gx=50.8,gy=77.9,pickupZone="Western Plaguelands"},
 [6187]={giver="Highlord Bolvar Fordragon",gx=80.2,gy=38.4,pickupZone="Stormwind City"},
 [5721]={giver="Chromie",gx=39.5,gy=66.8,pickupZone="Western Plaguelands"},
 [4787]={giver="Yeh'kinya",gx=67,gy=22.4,pickupZone="Tanaris"},
 [5342]={giver="Alexi Barov",gx=83.1,gy=71.6,pickupZone="Tirisfal Glades"},
 [5804]={giver="Apothecary Dithers",gx=83.3,gy=69.2,pickupZone="Tirisfal Glades"},
}
for _,r in ipairs(ns.records or {}) do
 local v=r.id and p[r.id]
 if v then
  if not r.giver or r.giver=="Unknown" or r.giver=="Unverified" then r.giver=v.giver end
  if type(r.gx)~="number" or type(r.gy)~="number" then
   r.gx,r.gy=v.gx,v.gy
   r.pickupZone=v.pickupZone
   r.pickup=r.pickup or v.pickupZone
  end
 end
end
