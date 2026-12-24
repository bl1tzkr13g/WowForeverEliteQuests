local _, ns = ...
-- All three Hillsbrad-listed quests with physical objectives in this zone.
-- Two additional confirmed Purgation Isle objectives load from CoverageBatch.lua.
-- Source: Wowhead Forever Elite list / ForeverGuide NPC and object locations.
ns.AddRecords({
 {id=541,level=30,min=19,name="Battle of Hillsbrad",giver="High Executor Darthalia",pickup="Tarren Mill, Hillsbrad Foothills",pickupZone="Hillsbrad Foothills",gx=62.3,gy=20.5,zone="Hillsbrad Foothills",subzone="Dun Garok",faction="Horde",questType="elite",x=71.5,y=79.8,notes="Defeat elite Dun Garok Mountaineers, Riflemen, Priests and Captain Ironhill. Requires Battle of Hillsbrad (539). Objective waypoint is an Ironhill spawn hint."},
 {id=517,level=30,min=24,name="Elixir of Agony",giver="Apothecary Lydon",pickup="Tarren Mill, Hillsbrad Foothills",pickupZone="Hillsbrad Foothills",gx=61.4,gy=19.1,zone="Hillsbrad Foothills",subzone="Dun Garok",faction="Horde",questType="elite",x=72.4,y=79.8,notes="Retrieve a Keg of Shindigger Stout (object 1727) inside Dun Garok. Requires Elixir of Agony (515). Coordinate is one source object location."},
 {id=547,level=30,min=26,name="Humbert's Sword",giver="Deathguard Humbert",pickup="Tarren Mill, Hillsbrad Foothills",pickupZone="Hillsbrad Foothills",gx=62.8,gy=20.2,zone="Hillsbrad Foothills",subzone="Dun Garok",faction="Horde",questType="elite",x=70.5,y=79.7,notes="Retrieve the sword from elite Dun Garok dwarves. Objective coordinate is a source mountaineer spawn hint."},
})
