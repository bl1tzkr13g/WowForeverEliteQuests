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
