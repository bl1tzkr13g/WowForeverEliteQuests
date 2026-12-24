local addonName, ns = ...
local root=CreateFrame("Frame","ForeverEliteQuestsFrame",UIParent,"BackdropTemplate")
root:SetSize(850,565)
root:SetPoint("CENTER")
root:SetFrameStrata("DIALOG")
root:SetMovable(true)
root:EnableMouse(true)
root:RegisterForDrag("LeftButton")
root:SetScript("OnDragStart",root.StartMoving)
root:SetScript("OnDragStop",root.StopMovingOrSizing)
root:SetClampedToScreen(true)
root:SetBackdrop({bgFile="Interface\\Buttons\\WHITE8X8",edgeFile="Interface\\Tooltips\\UI-Tooltip-Border",edgeSize=14,insets={left=3,right=3,top=3,bottom=3}})
root:SetBackdropColor(.035,.045,.065,.98)
root:SetBackdropBorderColor(.67,.51,.22,1)
root:Hide()
local function font(parent,x,y,size,color)
 local f=parent:CreateFontString(nil,"OVERLAY","GameFontNormal")
 f:SetPoint("TOPLEFT",x,y)
 f:SetFont("Fonts\\FRIZQT__.TTF",size,"OUTLINE")
 if color then f:SetTextColor(unpack(color)) end
 f:SetJustifyH("LEFT")
 return f
end
local title=font(root,18,-18,19,{1,.8,.35})
title:SetText("FOREVER ELITE QUESTS  |  Outdoor 1-60")
local subtitle=font(root,19,-46,11,{.7,.75,.8})
subtitle:SetText("Objective location: Zone > Subzone  |  quest giver shown on each card")
local close=CreateFrame("Button",nil,root,"UIPanelCloseButton")
close:SetPoint("TOPRIGHT",-8,-7)
local search=CreateFrame("EditBox",nil,root,"InputBoxTemplate")
search:SetSize(300,24)
search:SetPoint("TOPLEFT",20,-75)
search:SetAutoFocus(false)
search:SetText("")
local hint=font(root,332,-80,11,{.67,.71,.75})
hint:SetText("Search names, zones, quest givers")
local zonesFrame=CreateFrame("ScrollFrame",nil,root)
zonesFrame:SetPoint("TOPLEFT",18,-111)
zonesFrame:SetSize(190,406)
local zonesContent=CreateFrame("Frame",nil,zonesFrame)
zonesContent:SetSize(167,406)
zonesFrame:SetScrollChild(zonesContent)
local areasFrame=CreateFrame("ScrollFrame",nil,root)
areasFrame:SetPoint("TOPLEFT",219,-111)
areasFrame:SetSize(208,406)
local areasContent=CreateFrame("Frame",nil,areasFrame)
areasContent:SetSize(185,406)
areasFrame:SetScrollChild(areasContent)
local questsFrame=CreateFrame("ScrollFrame",nil,root)
questsFrame:SetPoint("TOPLEFT",443,-111)
questsFrame:SetSize(385,406)
local questsContent=CreateFrame("Frame",nil,questsFrame)
questsContent:SetSize(360,406)
questsFrame:SetScrollChild(questsContent)
-- Wheel-scrolling without the default template's oversized arrows and tracks.
local function wheel(frame,content)
 frame:EnableMouseWheel(true)
 frame:SetScript("OnMouseWheel",function(self,delta)
  local maxScroll=math.max(0,content:GetHeight()-self:GetHeight())
  self:SetVerticalScroll(math.max(0,math.min(maxScroll,self:GetVerticalScroll()-delta*52)))
 end)
end
wheel(zonesFrame,zonesContent)
wheel(areasFrame,areasContent)
wheel(questsFrame,questsContent)
local footer=font(root,19,-532,11,{.75,.7,.58})
footer:SetText("Left-click: Get waypoint  |  Shift-click: objective map  |  Right-click: mark complete / undo")
local zoneButtons,areaButtons,questButtons={},{},{}
local selectedZone,selectedArea=nil,nil
local function clearButtons(buttons)
 for _,b in ipairs(buttons) do b:Hide() end
end
local function createRow(parent,list,w,h,y)
 local i=#list+1
 local b=CreateFrame("Button",nil,parent,"BackdropTemplate")
 b:SetSize(w,h)
 b:SetPoint("TOPLEFT",0,-y)
 b:SetBackdrop({bgFile="Interface\\Buttons\\WHITE8X8"})
 b:SetBackdropColor(.09,.12,.17,.95)
 local t=b:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")
 t:SetPoint("TOPLEFT",6,-5)
 t:SetPoint("BOTTOMRIGHT",-5,5)
 t:SetJustifyH("LEFT")
 t:SetJustifyV("TOP")
 t:SetTextColor(.9,.77,.44)
 b.label=t
 b:SetScript("OnEnter",function(self)self:SetBackdropColor(.18,.26,.28,1)end)
 b:SetScript("OnLeave",function(self)self:SetBackdropColor(.09,.12,.17,.95)end)
 list[i]=b
 return b
end
local function orderedKeys(t)
 local a={} for k in pairs(t) do a[#a+1]=k end
 table.sort(a)
 return a
end
local function match(r,s)
 if s=="" then return true end
 for _,v in ipairs({r.name,r.zone,r.subzone,r.giver,r.pickup}) do
  if type(v)=="string" and v:lower():find(s,1,true) then return true end
 end
 return false
end
local function matchesClass(r)
 local _, playerClass=UnitClass("player")
 if r.class and r.class~=playerClass then return false end
 if r.classes then
  for _,class in ipairs(r.classes) do if class==playerClass then return true end end
  return false
 end
 return true
end
local function makeIndex()
 local data={}
 for _,zone in ipairs(ns.zoneCatalog or {}) do data[zone]={} end
 local s=(search:GetText() or ""):lower():gsub("^%s+",""):gsub("%s+$","")
 for _,r in ipairs(ns.records) do
  if ns.IsCatalogElite(r) and (not r.faction or r.faction==UnitFactionGroup("player")) and matchesClass(r) and match(r,s) then
   data[r.zone]=data[r.zone] or {}
   data[r.zone][r.subzone]=data[r.zone][r.subzone] or {}
   table.insert(data[r.zone][r.subzone],r)
  end
 end
 return data
end
local refresh
refresh=function()
 local idx=makeIndex()
 local zones=orderedKeys(idx)
 if not selectedZone or not idx[selectedZone] then selectedZone=zones[1] end
 local areas=idx[selectedZone] and orderedKeys(idx[selectedZone]) or {}
 if not selectedArea or not (idx[selectedZone] and idx[selectedZone][selectedArea]) then selectedArea=areas[1] end
 clearButtons(zoneButtons)
 clearButtons(areaButtons)
 clearButtons(questButtons)
 local zy=0
 for _,zone in ipairs(zones) do
  local b=createRow(zonesContent,zoneButtons,163,38,zy)
  local n=0 for _,a in pairs(idx[zone]) do n=n+#a end
  b.label:SetText(zone.."\n|cff999999"..n.." quests|r")
  if zone==selectedZone then b:SetBackdropColor(.15,.25,.24,1) end
  b:SetScript("OnClick",function()selectedZone=zone;selectedArea=nil;areasFrame:SetVerticalScroll(0);questsFrame:SetVerticalScroll(0);refresh()end)
  zy=zy+41
 end
 zonesContent:SetHeight(math.max(406,zy))
 local ay=0
 for _,area in ipairs(areas) do
  local b=createRow(areasContent,areaButtons,182,57,ay)
  b.label:SetText(area.."\n|cff999999"..#idx[selectedZone][area].." quests|r")
  if area==selectedArea then b:SetBackdropColor(.15,.25,.24,1) end
  b:SetScript("OnClick",function()selectedArea=area;questsFrame:SetVerticalScroll(0);refresh()end)
  ay=ay+60
 end
 areasContent:SetHeight(math.max(406,ay))
 local qy=0
 if selectedZone and selectedArea then
  for _,r in ipairs(idx[selectedZone][selectedArea]) do
   local b=createRow(questsContent,questButtons,354,116,qy)
   local status=ns.Status(r)
   local function pos(x,y)
    if type(x)=="number" and type(y)=="number" then return string.format("%.1f, %.1f",x,y) end
    return "coordinates unverified"
   end
   -- Zone entries often omit giver/pickup while Chains.lua contains the
   -- same quest ID with the NPC and coordinates. Resolve by ID at render time.
   local step=r.id and ns.chainSteps and ns.chainSteps[r.id] or nil
   local function known(v)
    return type(v)=="string" and v~="" and v~="Unknown" and v~="Unverified" and v~="Unmapped Forever Zone" and not v:lower():find("needs confirmation",1,true) and not v:lower():find("unverified",1,true)
   end
   local giver=known(r.giver) and r.giver or (step and known(step.giver) and step.giver) or nil
   local pickupZone=known(r.pickup) and r.pickup or (step and known(step.pickup) and step.pickup) or nil
   local gx,gy=r.gx,r.gy
   if (type(gx)~="number" or type(gy)~="number") and step then gx,gy=step.gx,step.gy end
   local pickup
   if giver then
    pickup=giver.." — "..(pickupZone or "pickup zone not verified").." ("..pos(gx,gy)..")"
   elseif pickupZone then
    pickup="Quest starts in "..pickupZone.." ("..pos(gx,gy).."); giver not verified"
   else
    pickup="Quest giver not verified; objective area: "..(r.subzone or r.zone)
   end
   local category=(ns.IsConfirmedElite and ns.IsConfirmedElite(r)) and "Elite-listed (allowlist)" or (r.questType=="eliteNPC" and "Elite NPC encounter (candidate)" or "Elite-area candidate")
   local levelText=r.level and tostring(r.level) or "?"
   local minText=r.min and tostring(r.min) or "?"
   local msg=string.format("|cffffcb59%s|r  |cffaaaaaa[%s / level %s / min %s]|r\n|cff9bdbbc%s|r\nGet: %s\nObjective: %s (%s)",r.name,category,levelText,minText,status,pickup,r.subzone,pos(r.x,r.y))
   if r.pickupAlternates then msg=msg.."\nAlternate Get: "..r.pickupAlternates end
   local chain=ns.ChainFor and ns.ChainFor(r.id) or {}
   local alternativeLines=0
   if #chain>1 then
    msg=msg.."\n|cffffd477Required chain ("..(#chain-1).." prerequisites):|r"
    for i,step in ipairs(chain) do
     local state=ns.Status(step)
     local tag=i==#chain and " [ELITE]" or " [prerequisite]"
     local questName=(ns.questNames and ns.questNames[step.id]) or step.name
     if not questName or questName=="" or questName:match("^Quest %d+$") then
      questName="Quest "..tostring(step.id).." (name unverified)"
     end
     msg=msg.."\n"..i..". "..questName.." (#"..tostring(step.id)..")"..tag.." — "..state
     if step.preAny and #step.preAny>0 then
      local alternatives={}
      for _,pid in ipairs(step.preAny) do alternatives[#alternatives+1]="#"..pid end
      msg=msg.."\n    One of: "..table.concat(alternatives,", ")
      alternativeLines=alternativeLines+1
     end
    end
   elseif r.prereq then
    msg=msg.."\nPrerequisites not fully verified: "..r.prereq
   end
   local followups=ns.chainFollowups and ns.chainFollowups[r.id] or nil
   if followups and #followups>0 then
    msg=msg.."\n|cffffd477Next in chain:|r"
    for _,nextID in ipairs(followups) do
     local nextStep=ns.chainSteps and ns.chainSteps[nextID]
     local nextName=(ns.questNames and ns.questNames[nextID]) or (nextStep and nextStep.name) or ("Quest "..nextID)
     msg=msg.."\n"..nextName.." (#"..nextID..") [follow-up] — "..(nextStep and ns.Status(nextStep) or "Not tracked")
    end
   end
   local height=math.max(116,105+(#chain>1 and (#chain+1+alternativeLines)*17 or 0)+(followups and (#followups+1)*17 or 0))
   b:SetHeight(height)
   b.label:SetText(msg)
   b:RegisterForClicks("LeftButtonUp","RightButtonUp")
   b:SetScript("OnClick",function(_,button)
    if button=="RightButton" then
     local marked=ns.ToggleManualCompleted(r)
     print("|cffffcc66Elite Quests:|r "..r.name..(marked and " marked completed manually." or " manual completion cleared."))
     refresh()
     return
    end
    if IsShiftKeyDown() then ns.OpenMap(r,false) else
     ns.OpenMap({id=r.id,name=r.name,giver=giver,pickup=pickupZone,gx=gx,gy=gy,pickupMapID=r.pickupMapID or (step and step.pickupMapID),pickupZone=r.pickupZone or pickupZone,zone=r.zone},true)
    end
    if r.notes then print("|cffffcc66Elite Quests:|r "..r.notes) end
   end)
   qy=qy+height+4
  end
 end
 if qy==0 then
  local b=createRow(questsContent,questButtons,354,75,0)
  b.label:SetText("No indexed elite quests here yet.\nThe full 1-60 catalog is still being expanded.")
  b:SetScript("OnClick",nil)
 end
 questsContent:SetHeight(math.max(406,qy))
end
search:SetScript("OnTextChanged",function()selectedZone=nil;selectedArea=nil;refresh()end)
local event=CreateFrame("Frame")
event:RegisterEvent("PLAYER_LOGIN")
event:RegisterEvent("QUEST_LOG_UPDATE")
event:RegisterEvent("PLAYER_LEVEL_UP")
event:SetScript("OnEvent",function(_,e)
 if e=="PLAYER_LOGIN" then
  print("|cffffcc66Forever Elite Quests:|r /elite opens the browser")
 end
 if root:IsShown() then refresh() end
end)
function ns.Toggle()
 if root:IsShown() then root:Hide() else refresh();root:Show() end
end