local addonName, ns = ...
-- Self-contained minimap launcher; no external libraries required.
local launcher = CreateFrame("Button", "ForeverEliteQuestsMinimapButton", Minimap)
launcher:SetSize(32, 32)
launcher:SetFrameStrata("TOOLTIP")
launcher:SetFrameLevel((Minimap:GetFrameLevel() or 1) + 50)
launcher:EnableMouse(true)
launcher:RegisterForClicks("LeftButtonUp", "RightButtonUp")
launcher:RegisterForDrag("LeftButton")
launcher:SetClampedToScreen(true)

-- Single custom image: mirrored gold elite dragon + Forever Guide-style compass.
-- Install Textures/ForeverEliteMinimap.tga alongside the addon files.
-- One texture prevents the old split-atlas dragon and border artifacts.
local artwork = launcher:CreateTexture(nil, "ARTWORK")
artwork:SetTexture("Interface\\AddOns\\ForeverEliteQuests\\Textures\\ForeverEliteMinimap")
artwork:SetSize(66, 66)
artwork:SetPoint("CENTER", launcher, "CENTER", -12, 0)
artwork:SetTexCoord(0, 1, 0, 1)
launcher:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
launcher:SetAlpha(1)

local function settings()
 ForeverEliteQuestsDB = ForeverEliteQuestsDB or {}
 ForeverEliteQuestsDB.minimap = ForeverEliteQuestsDB.minimap or {}
 return ForeverEliteQuestsDB.minimap
end
local function place()
 launcher:SetParent(Minimap)
 launcher:SetAlpha(1)
 local angle = math.rad(tonumber(settings().angle) or 225)
 launcher:ClearAllPoints()
 launcher:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle)*107, math.sin(angle)*107)
 launcher:Show()
end
local function angleForCursor()
 local x,y=GetCursorPosition()
 local scale=Minimap:GetEffectiveScale()
 local cx,cy=Minimap:GetCenter()
 local dx,dy=x/scale-cx,y/scale-cy
 -- WoW's Lua provides math.atan2, but avoid relying on it on other clients.
 if math.atan2 then return math.deg(math.atan2(dy,dx)) end
 if dx==0 then return dy>=0 and 90 or 270 end
 local a=math.deg(math.atan(dy/dx))
 if dx<0 then a=a+180 end
 return a
end
launcher:SetScript("OnDragStart",function(self)
 if settings().locked then return end
 self:SetScript("OnUpdate",function()
  settings().angle=angleForCursor()
  place()
 end)
end)
launcher:SetScript("OnDragStop",function(self)
 self:SetScript("OnUpdate",nil)
 place()
end)
launcher:SetScript("OnClick",function(_,button)
 if button=="LeftButton" then
  if ns.Toggle then ns.Toggle() end
 else
  settings().locked=not settings().locked
  print("|cffffcc66Forever Elite Quests:|r button "..(settings().locked and "locked" or "unlocked"))
 end
end)
launcher:SetScript("OnEnter",function(self)
 GameTooltip:SetOwner(self,"ANCHOR_LEFT")
 GameTooltip:AddLine("Forever Elite Quests",1,.8,.3)
 GameTooltip:AddLine("Left-click: open / close",1,1,1)
 GameTooltip:AddLine("Drag: move icon",.8,.8,.8)
 GameTooltip:AddLine("Right-click: lock / unlock",.8,.8,.8)
 GameTooltip:Show()
end)
launcher:SetScript("OnLeave",function() GameTooltip:Hide() end)

SLASH_FOREVERELITEMAP1="/elitemap"
SlashCmdList.FOREVERELITEMAP=function(msg)
 local db=settings()
 if msg=="reset" then db.angle=225;db.locked=false end
 if msg=="hide" then launcher:Hide();print("Elite Quests minimap icon hidden until reload.");return end
 place()
 print("|cffffcc66Forever Elite Quests:|r minimap icon shown at angle "..tostring(db.angle or 225))
end
local f=CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")
f:SetScript("OnEvent",function()
 place()
 print("|cffffcc66Forever Elite Quests:|r minimap launcher ready (/elitemap reset)")
end)
place()
