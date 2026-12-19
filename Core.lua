local addonName, ns = ...
ns.colors = { gold={1,.78,.3}, green={.45,.88,.72}, grey={.67,.71,.75} }
local function safeCall(fn, ...)
 if type(fn)~="function" then return nil end
 local ok, value = pcall(fn,...)
 if ok then return value end
end
function ns.Level() return UnitLevel("player") or 1 end
function ns.Completed(rec)
 if not rec.id then return false end
 if C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted then
  return safeCall(C_QuestLog.IsQuestFlaggedCompleted,rec.id) == true
 end
 if IsQuestFlaggedCompleted then return safeCall(IsQuestFlaggedCompleted,rec.id)==true end
 return false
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
 if ns.Completed(rec) then return "Complete" end
 if ns.InLog(rec) then return "In log" end
 if rec.min and ns.Level()<rec.min then return "Too low" end
 if not rec.id then return "Unverified" end
 if rec.prereq then return "Check prerequisites" end
 return "Level eligible"
end
function ns.OpenMap(rec, pickup)
 if ToggleWorldMap then ToggleWorldMap() end
 local text=pickup and (rec.giver.." / "..rec.pickup) or (rec.subzone.." / "..rec.zone)
 local x=pickup and rec.gx or rec.x
 local y=pickup and rec.gy or rec.y
 print("|cffffcc66Elite Quests:|r "..text.." (~"..tostring(x or "?")..", "..tostring(y or "?")..")")
end
SLASH_FOREVERELITE1="/elite"
SLASH_FOREVERELITE2="/feq"
SlashCmdList.FOREVERELITE=function() ns.Toggle() end