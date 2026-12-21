local _,ns=...
-- Verified object starters: ForeverGuide QuestDB sobj -> ObjectDB starts[id] and spawn.
-- An object starter is not an NPC giver; use the actual clickable gameobject.
local starters={
 [566]={giver="WANTED",gx=62.6,gy=20.8,pickupZone="Hillsbrad Foothills",pickup="Tarren Mill, Hillsbrad Foothills",objectID=1763,alternates="Another WANTED board at 62.6, 20.7"},
 [176]={giver="Wanted Poster",gx=24.6,gy=74.7,pickupZone="Elwynn Forest",pickup="Elwynn Forest",objectID=68,alternates="Second Wanted Poster at 24.6, 78.2"},
 [567]={giver="Dangerous!",gx=62.6,gy=19.7,pickupZone="Hillsbrad Foothills",pickup="Tarren Mill, Hillsbrad Foothills",objectID=2008,alternates="Second Dangerous! notice at 62.5, 19.8"},
 [2781]={giver="Wanted Poster",gx=66.8,gy=22.3,pickupZone="Tanaris",pickup="Tanaris",objectID=142122,alternates="Second Wanted Poster at 51.8, 27.0"},
 [2875]={giver="Wanted Poster",gx=66.8,gy=22.3,pickupZone="Tanaris",pickup="Tanaris",objectID=142122,alternates="Second Wanted Poster at 51.8, 27.0"},
 [474]={giver="Dragonmaw Catapult",gx=47.5,gy=47,pickupZone="Wetlands",pickup="Wetlands",objectID=1609},
 [684]={giver="Wanted Board",gx=46,gy=47.8,pickupZone="Arathi Highlands",pickup="Arathi Highlands",objectID=2713},
 [685]={giver="Wanted Board",gx=46,gy=47.8,pickupZone="Arathi Highlands",pickup="Arathi Highlands",objectID=2713},
 [652]={giver="Stone of Inner Binding",gx=36.2,gy=57.4,pickupZone="Arathi Highlands",pickup="Arathi Highlands",objectID=2702},
 [642]={giver="Shards of Myzrael",gx=62.5,gy=33.7,pickupZone="Arathi Highlands",pickup="Arathi Highlands",objectID=138492},
 [651]={giver="Iridescent Shards",gx=84.3,gy=31,pickupZone="Arathi Highlands",pickup="Arathi Highlands",objectID=2701},
 [92706]={giver="WANTED",gx=62.6,gy=37.5,pickupZone="The Barrens",pickup="The Barrens",objectID=3972},
 [95885]={giver="Offering Stone",gx=58.1,gy=69.8,pickupZone="Silverpine Forest",pickup="Silverpine Forest",objectID=645153},
 [98025]={giver="WANTED: Murkdeep!",gx=37.2,gy=44.2,pickupZone="Darkshore",pickup="Darkshore",objectID=175320},
 [92858]={giver="WANTED!",gx=31.1,gy=43.8,pickupZone="Feralas",pickup="Feralas",objectID=581918},
 [256]={giver="WANTED",gx=37.3,gy=46.5,pickupZone="Loch Modan",pickup="Loch Modan",objectID=256},
 [169]={giver="Wanted: Gath'Ilzogg",gx=24.5,gy=46.2,pickupZone="Redridge Mountains",pickup="Redridge Mountains",objectID=60},
 [180]={giver="Wanted: Lieutenant Fangore",gx=21.7,gy=46.4,pickupZone="Redridge Mountains",pickup="Redridge Mountains",objectID=47},
 [249]={giver="Old Lion Statue",gx=79.4,gy=46.8,pickupZone="Redridge Mountains",pickup="Redridge Mountains",objectID=31},
 [95999]={giver="Wanted: Incinerator Gar'im",gx=24.3,gy=46.2,pickupZone="Redridge Mountains",pickup="Redridge Mountains",objectID=649051},
 [7701]={giver="Wanted/Missing/Lost & Found",gx=37.7,gy=26.5,pickupZone="Searing Gorge",pickup="Searing Gorge",objectID=179827},
 [8283]={giver="Wanted Poster: Deathclasp",gx=51.4,gy=38.3,pickupZone="Silithus",pickup="Silithus",objectID=180448},
 [6284]={giver="Wanted Poster: Besseleth",gx=59.1,gy=75.7,pickupZone="Stonetalon Mountains",pickup="Stonetalon Mountains",objectID=177904},
 [7861]={giver="Call to Arms!",gx=79.1,gy=79,pickupZone="The Hinterlands",pickup="The Hinterlands",objectID=179913},
 [5147]={giver="Wanted Poster - Arnak Grimtotem",gx=46,gy=50.9,pickupZone="Thousand Needles",pickup="Thousand Needles",objectID=176115},
 [398]={giver="Wanted!",gx=60.7,gy=51.5,pickupZone="Tirisfal Glades",pickup="Tirisfal Glades",objectID=711},
 [7862]={giver="Call to Arms!",gx=79.1,gy=79,pickupZone="The Hinterlands",pickup="The Hinterlands",objectID=179913},
 [2954]={giver="Uldum Pedestal",gx=37.6,gy=81.4,pickupZone="Tanaris",pickup="Tanaris",objectID=142343},
}
for _,rec in ipairs(ns.records or {}) do
 local s=rec.id and starters[rec.id]
 if s then
  rec.giver=s.giver
  rec.gx,rec.gy=s.gx,s.gy
  rec.pickup=s.pickup
  rec.pickupZone=s.pickupZone
  rec.starterObjectID=s.objectID
  rec.pickupAlternates=s.alternates
 end
end
