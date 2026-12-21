local addonName, ns = ...
-- User-provided seed entries, not a complete or independently verified database.
-- Quest IDs intentionally omitted until verified against Forever.
ns.records = {
 {zone="Thousand Needles",subzone="Darkcloud Pinnacle & Screeching Canyon",x=30,y=26,name="Hypercapacitor Gizmo",level=30,min=25,elite=true,giver="Wizlo Bearingshiner",pickup="Whitereach Post",gx=21.5,gy=32.5},
 {zone="Thousand Needles",subzone="Darkcloud Pinnacle & Screeching Canyon",x=30,y=26,name="Wanted - Arnak Grimtotem",level=29,min=25,elite=true,giver="Wanted Poster",pickup="Freewind Post",gx=45.4,gy=50.7},
 {zone="Thousand Needles",subzone="Highperch / Southern Harpy Cave",x=26,y=50,name="Test of Endurance",level=30,min=25,elite=true,giver="Dorn Plainstalker",pickup="Thousand Needles",gx=54,gy=41.5,prereq="Test of Faith"},
 {zone="Thousand Needles",subzone="The Weathered Nook / West of Whitereach Post",x=26,y=30,name="Steelsnap",level=30,min=25,elite=true,giver="Magatha Grimtotem",pickup="Freewind Post",gx=45.1,gy=50.8},
 {zone="Thousand Needles",subzone="The Weathered Nook / West of Whitereach Post",x=26,y=30,name="Arikara",level=28,min=25,elite=true,giver="Motega Firemane",pickup="Whitereach Post",gx=21.6,gy=32.8,prereq="Alien Egg"},
 {zone="Alterac Mountains",subzone="Ruins of Alterac",x=40,y=50,name="The Crown of Will (Parts 1-5)",level=34,min=34,elite=true,giver="Melisara",pickup="Tarren Mill",gx=62.6,gy=20.6,notes="Quest chain; individual parts require distinct IDs and level checks."},
 {zone="Alterac Mountains",subzone="Ruins of Alterac",x=40,y=50,name="Infiltration",level=35,min=30,elite=true,giver="Gol'dir",pickup="Strahnbrad",gx=60,gy=43.8},
 {zone="Alterac Mountains",subzone="Strahnbrad",x=59,y=44,name="Strahnbrad Mystery (Forever)",level=36,min=25,elite=true,giver="Unverified",pickup="Tarren Mill / Alterac border",gx=62.4,gy=20.4},
 {zone="Alterac Mountains",subzone="Strahnbrad",x=59,y=44,name="Gol'dir",level=36,min=31,elite=true,giver="Gol'dir",pickup="Strahnbrad",gx=60,gy=43.8,prereq="Prison Break In"},
 {zone="Arathi Highlands",subzone="Stromgarde Keep",x=27,y=63,name="Stromgarde Badges",level=37,min=30,elite=true,giver="Zengu",pickup="Hammerfall",gx=73.8,gy=33.9},
 {zone="Arathi Highlands",subzone="Stromgarde Keep",x=27,y=63,name="Guile of the Raptor (Part 3)",level=37,min=30,elite=true,giver="Tor'gan",pickup="Hammerfall",gx=74.6,gy=36.4},
 {zone="Arathi Highlands",subzone="Stromgarde Keep",x=27,y=63,name="Foul Magics",level=40,min=33,elite=true,giver="Tor'gan",pickup="Hammerfall",gx=74.6,gy=36.4,notes="Also spans Northfold Manor (~31, 28)."},
 {zone="Arathi Highlands",subzone="Boulderfist Hall",x=54,y=77,name="Call to Arms (Part 3)",level=38,min=30,elite=true,giver="Drum Fel",pickup="Hammerfall",gx=74.2,gy=33.9},
 {zone="Arathi Highlands",subzone="Drywhisker Gorge",x=78,y=37,name="The Princess Trapped",level=37,min=30,elite=true,giver="Shards of Myzrael",pickup="North of Hammerfall",gx=62.5,gy=33.8},
 {zone="Stranglethorn Vale",subzone="Kurzen's Compound",x=49,y=4,name="Colonel Kurzen",level=40,min=30,elite=true,giver="Nimboya",pickup="Grom'gol Base Camp",gx=32.2,gy=27.8,prereq="Bad Medicine"},
 {zone="Stranglethorn Vale",subzone="Ruins of Zul'Kunda & Balia'mah",x=46,y=32,name="Split Bone Necklace",level=42,min=35,elite=true,giver="Kin'weelay",pickup="Grom'gol Base Camp",gx=32.2,gy=27.8},
 {zone="Stranglethorn Vale",subzone="Lake Nazferiti / Southeastern Jungle",x=38,y=35,name="Big Game Hunter",level=43,min=28,elite=true,giver="Hemet Nesingwary",pickup="Nesingwary's Expedition",gx=35.7,gy=10.8,prereq="Mastery chains"},
 {zone="Stranglethorn Vale",subzone="Southern STV / Venture Co. & Mistvale Valley",x=32,y=66,name="Mok'thardin's Enchantment (Part 4)",level=41,min=33,elite=true,giver="Far Seer Mok'thardin",pickup="Grom'gol Base Camp",gx=32,gy=29.2},
}
-- Merge duplicate ID+objective-zone records without losing useful source metadata.
-- Zone-specific records load before provisional index records in the TOC.
-- Never replace verified objective locations with catalog-only placeholders.
local function isKnown(v)
 return v ~= nil and v ~= "" and v ~= "Unverified"
end
function ns.AddRecords(extra)
 for _, r in ipairs(extra or {}) do
  if type(r)=="table" and r.zone and r.subzone and r.name then
   local existingMatch
   if r.id then
    for _, existing in ipairs(ns.records) do
     if existing.id == r.id and existing.zone == r.zone then
      existingMatch=existing
      break
     end
    end
   end
   if existingMatch then
    -- A later research-index record may supply a missing level, minimum
    -- level, giver, or source; it must not overwrite an objective's zone,
    -- subzone, coordinates, notes, classification, or other trusted fields.
    for _, key in ipairs({"level","min","giver","pickup","gx","gy","faction"}) do
     if not isKnown(existingMatch[key]) and isKnown(r[key]) then
      existingMatch[key]=r[key]
     end
    end
    if not isKnown(existingMatch.source) and isKnown(r.source) then
     existingMatch.source=r.source
    end
   else
    ns.records[#ns.records+1]=r
   end
  end
 end
end
