local addonName, ns = ...
ns.colors = { gold={1,.78,.3}, green={.45,.88,.72}, grey={.67,.71,.75} }
local function safeCall(fn, ...)
 if type(fn)~="function" then return nil end
 local ok, value = pcall(fn,...)
 if ok then return value end
end
function ns.Level() return UnitLevel("player") or 1 end
-- Saved per character, so marking a quest on one alt never changes another.
local function manualMarks()
 if type(ForeverEliteQuestsDB)~="table" then ForeverEliteQuestsDB={} end
 if type(ForeverEliteQuestsDB.manualCompleted)~="table" then ForeverEliteQuestsDB.manualCompleted={} end
 local character=(UnitGUID and UnitGUID("player")) or ((UnitName("player") or "Unknown").."-"..(GetRealmName and GetRealmName() or "Unknown"))
 if type(ForeverEliteQuestsDB.manualCompleted[character])~="table" then
  ForeverEliteQuestsDB.manualCompleted[character]={}
 end
 return ForeverEliteQuestsDB.manualCompleted[character]
end
function ns.AutoCompleted(rec)
 if not rec or not rec.id then return false end
 if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then
  if safeCall(C_QuestLog.IsQuestFlaggedCompleted,rec.id)==true then return true end
 end
 if IsQuestFlaggedCompleted then
  if safeCall(IsQuestFlaggedCompleted,rec.id)==true then return true end
 end
 return false
end
function ns.ManuallyCompleted(rec)
 return rec and rec.id and manualMarks()[tostring(rec.id)]==true or false
end
function ns.Completed(rec)
 return ns.AutoCompleted(rec) or ns.ManuallyCompleted(rec)
end
function ns.ToggleManualCompleted(rec)
 if not rec or not rec.id then return false end
 local marks=manualMarks()
 local key=tostring(rec.id)
 if marks[key] then marks[key]=nil else marks[key]=true end
 return marks[key]==true
end
function ns.InLog(rec)
 if not rec.id then return false end
 if C_QuestLog and C_QuestLog.IsOnQuest then
  local v=safeCall(C_QuestLog.IsOnQuest,rec.id)
  if v~=nil then return v==true end
 end
 local n=GetNumQuestLogEntries and GetNumQuestLogEntries() or 0
 for i=1,n do
  if C_QuestLog and C_QuestLog.GetInfo then
   local info=safeCall(C_QuestLog.GetInfo,i)
   if info and info.questID==rec.id then return true end
  elseif GetQuestLogTitle then
   local _,_,_,_,_,_,_,questID=GetQuestLogTitle(i)
   if questID==rec.id then return true end
  end
 end
 return false
end
function ns.Status(rec)
 if ns.AutoCompleted(rec) then return "Completed (WoW)" end
 if ns.ManuallyCompleted(rec) then return "Completed (manual)" end
 if ns.InLog(rec) then return "In log" end
 if rec.min and ns.Level()<rec.min then return "Too low" end
 if not rec.id then return "Unverified" end
 if rec.prereq then return "Check prerequisites" end
 return "Level eligible"
end
-- Place a real pickup waypoint; TomTom takes priority when installed.
-- Blizzard's built-in user waypoint is the fallback.
function ns.SetPickupWaypoint(rec)
 local x,y=rec.gx,rec.gy
 local mapID=rec.pickupMapID
 -- Resolve zone map IDs for the Classic client rather than assuming retail IDs.
 if C_Map and C_Map.GetMapChildrenInfo then
  local wanted=rec.pickupZone or rec.zone
  local function findZone(root)
   local children=C_Map.GetMapChildrenInfo(root,Enum and Enum.UIMapType and Enum.UIMapType.Zone or 3,true) or {}
   for _,info in ipairs(children) do
    if info.name==wanted then return info.mapID end
   end
  end
  if wanted then mapID=findZone(1414) or findZone(1415) or findZone(12) or findZone(13) or mapID end
 end
 if type(x)~="number" or type(y)~="number" or not mapID then
  print("|cffffcc66Elite Quests:|r No verified quest pickup waypoint for "..(rec.name or "this quest"))
  return false
 end
 local label="Get: "..(rec.giver or rec.name or "Quest")
 if TomTom and type(TomTom.AddWaypoint)=="function" then
  local ok=pcall(TomTom.AddWaypoint,TomTom,mapID,x/100,y/100,{title=label,persistent=false,minimap=true,world=true})
  if ok then
   print("|cffffcc66Elite Quests:|r Waypoint: "..label)
   return true
  end
 end
 if C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
  local point=UiMapPoint.CreateFromCoordinates(mapID,x/100,y/100)
  if point then
   local ok=pcall(C_Map.SetUserWaypoint,point)
   if ok then
    if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
     pcall(C_SuperTrack.SetSuperTrackedUserWaypoint,true)
    end
    print("|cffffcc66Elite Quests:|r Waypoint: "..label)
    return true
   end
  end
 end
 print("|cffffcc66Elite Quests:|r Waypoint API unavailable. /way "..string.format("%.1f %.1f",x,y).." "..label)
 return false
end
function ns.OpenMap(rec, pickup)
 if pickup then
  return ns.SetPickupWaypoint(rec)
 end
 if ToggleWorldMap then ToggleWorldMap() end
 print("|cffffcc66Elite Quests:|r Objective: "..(rec.subzone or rec.zone or "?").." ("..tostring(rec.x or "?")..", "..tostring(rec.y or "?")..")")
end

SLASH_FOREVERELITE1="/elite"
SLASH_FOREVERELITE2="/feq"
SlashCmdList.FOREVERELITE=function() ns.Toggle() end