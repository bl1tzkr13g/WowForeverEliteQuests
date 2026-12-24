-- Data-only regression check; no game client, UI frame or network calls.
local ns={}
SlashCmdList={}
for path in io.lines("ForeverEliteQuests.toc") do
 if path:match("%.lua$") then
  local chunk,err=loadfile(path)
  assert(chunk,err)
  if path~="UI.lua" and path~="Minimap.lua" then chunk("ForeverEliteQuests",ns) end
 end
end
assert(type(ns.IsCatalogElite)=="function","Catalog predicate missing")
local seen={}
for _,r in ipairs(ns.records) do
 if type(r.id)=="number" and ns.IsCatalogElite(r) and not seen[r.id] then
  seen[r.id]=true
  print("VISIBLE|"..r.id)
 end
end
for _,id in ipairs({5088,5151,92706,99052,96876}) do
 assert(seen[id] and ns.confirmedEliteIDs[id],"Known omission "..id.." is not visible/allowlisted")
end
local chain=ns.ChainFor(5088)
local expected={4821,4865,5062,5088}
assert(#chain==#expected,"Arikara prerequisite chain length mismatch")
for i,id in ipairs(expected) do assert(chain[i].id==id,"Arikara prerequisite sequence mismatch") end

-- Hillsbrad follow-up: exact physical objective IDs, factions and pickup map.
local hillsbradExpected={[517]="Horde",[541]="Horde",[547]="Horde",[8965]="Both",[8988]="Both"}
local alteracExpected={[540]="Alliance",[518]="Horde",[519]="Horde",[520]="Horde"}
local zoneCounts={}
for _,r in ipairs(ns.records) do
 if ns.IsCatalogElite(r) and type(r.id)=="number" then
  if r.zone=="Hillsbrad Foothills" then
   local side=hillsbradExpected[r.id]
   assert(side,"Unexpected Hillsbrad objective "..r.id)
   assert((r.faction or "Both")==side,"Incorrect Hillsbrad faction "..r.id)
   assert(r.subzone==((r.id==8965 or r.id==8988) and "Purgation Isle" or "Dun Garok"),"Incorrect Hillsbrad subzone "..r.id)
   zoneCounts[r.id]=(zoneCounts[r.id] or 0)+1
  end
  if alteracExpected[r.id] then
   assert(r.zone=="Alterac Mountains","Misassigned Alterac objective "..r.id)
   assert(r.pickupZone=="Hillsbrad Foothills","Incorrect pickup map "..r.id)
   assert(r.faction==alteracExpected[r.id],"Incorrect Alterac faction "..r.id)
  end
 end
end
for id in pairs(hillsbradExpected) do
 assert(zoneCounts[id]==1 and ns.confirmedEliteIDs[id],"Missing or duplicate Hillsbrad quest "..id)
end
for id in pairs(alteracExpected) do
 assert(seen[id] and ns.confirmedEliteIDs[id],"Missing Alterac quest "..id)
end
assert(not seen[567],"Normal-rank Dangerous! should stay deferred")
