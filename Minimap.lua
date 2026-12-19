local addonName, ns = ...
-- Standalone minimap launcher; does not require LibDBIcon.
local launcher = CreateFrame("Button", "ForeverEliteQuestsMinimapButton", Minimap)
launcher:SetSize(31,31)
launcher:SetFrameStrata("MEDIUM")
launcher:SetFrameLevel(8)
launcher:RegisterForClicks("LeftButtonUp","RightButtonUp")
launcher:RegisterForDrag("LeftButton")
launcher:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
local bg=launcher:CreateTexture(nil,"BACKGROUND")
bg:SetSize(20,20)
bg:SetPoint("CENTER",0,0)
bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
local icon=launcher:CreateTexture(nil,"ARTWORK")
icon:SetSize(19,19)
icon:SetPoint("CENTER",0,0)
icon:SetTexture("Interface\\Icons\\Ability_Warrior_Charge")
local border=launcher:CreateTexture(nil,"OVERLAY")
border:SetSize(60,60)
border:SetPoint("CENTER",0,0)
border:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Elite")\nborder:SetTexCoord(0,0.5,0,1)
local function settings()
 ForeverEliteQuestsDB=ForeverEliteQuestsDB or {}
 ForeverEliteQuestsDB.minimap=ForeverEliteQuestsDB.minimap or {}
 return ForeverEliteQuestsDB.minimap
end
local function position()
 local degrees=math.rad(settings().angle or 215)
 launcher:ClearAllPoints()
 launcher:SetPoint("CENTER",Minimap,"CENTER",math.cos(degrees)*80,math.sin(degrees)*80)
end
local function updateDrag()
 local x,y=GetCursorPosition()
 local scale=Minimap:GetEffectiveScale()
 local cx,cy=Minimap:GetCenter()
 local dx,dy=x/scale-cx,y/scale-cy
 settings().angle=math.deg(math.atan2(dy,dx))
 position()
end
launcher:SetScript("OnDragStart",function(self)
 self.dragging=true
 self:SetScript("OnUpdate",updateDrag)
end)
launcher:SetScript("OnDragStop",function(self)
 self.dragging=false
 self:SetScript("OnUpdate",nil)
 position()
end)
launcher:SetScript("OnClick",function(_,button)
 if button=="LeftButton" then
  if ns.Toggle then ns.Toggle() end
 elseif button=="RightButton" then
  local db=settings()
  db.locked=not db.locked
  print("|cffffcc66Forever Elite Quests:|r minimap button "..(db.locked and "locked" or "unlocked"))
 end
end)
launcher:SetScript("OnEnter",function(self)
 GameTooltip:SetOwner(self,"ANCHOR_LEFT")
 GameTooltip:AddLine("Forever Elite Quests",1,.8,.3)
 GameTooltip:AddLine("Left-click: open / close",1,1,1)
 GameTooltip:AddLine("Right-click: lock / unlock position",.8,.8,.8)
 GameTooltip:AddLine("Drag: move around minimap",.8,.8,.8)
 GameTooltip:Show()
end)
launcher:SetScript("OnLeave",function()GameTooltip:Hide()end)
launcher:HookScript("OnDragStart",function(self)
 if settings().locked then self:SetScript("OnUpdate",nil) end
end)
local events=CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:SetScript("OnEvent",function()position()end)
