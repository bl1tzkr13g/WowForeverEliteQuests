local _, ns = ...
-- Verified prerequisite links transcribed from Forever Guide QuestDB (pre= IDs).
-- Only the three confirmed Elite targets are roots; normal quests appear as steps.
ns.chainSteps = {
 [969]={id=969,name="Luck Be With You",level=60,min=55,pre={},giver="Witch Doctor Mau'ari",gx=61.9,gy=38.3,zoneId=618,},
 [3844]={id=3844,name="It's a Secret to Everybody",level=52,min=47,pre={},giver="",},
 [3845]={id=3845,name="It's a Secret to Everybody",level=52,min=47,pre={3844},giver="",},
 [3908]={id=3908,name="It's a Secret to Everybody",level=52,min=47,pre={3845},giver="Linken",gx=44.7,gy=8.1,zoneId=490,},
 [3909]={id=3909,name="The Videre Elixir",level=52,min=47,pre={3908},giver="Donova Snowden",gx=31.3,gy=45.2,zoneId=618,},
 [3912]={id=3912,name="Meet at the Grave",level=52,min=47,pre={3909},giver="Donova Snowden",gx=31.3,gy=45.2,zoneId=618,},
 [3913]={id=3913,name="A Grave Situation",level=52,min=47,pre={3912},giver="Gaeriyan",gx=53.9,gy=23.3,zoneId=440,},
 [3914]={id=3914,name="Linken's Sword",level=52,min=47,pre={3913},giver="",},
 [3941]={id=3941,name="A Gnome's Assistance",level=52,min=47,pre={3914},giver="Linken",gx=44.7,gy=8.1,zoneId=490,},
 [3942]={id=3942,name="Linken's Memory",level=54,min=47,pre={3941},giver="J.D. Collie",gx=41.9,gy=2.7,zoneId=490,},
 [3961]={id=3961,name="Linken's Adventure",level=54,min=47,pre={4005},giver="J.D. Collie",gx=41.9,gy=2.7,zoneId=490,},
 [3962]={id=3962,name="It's Dangerous to Go Alone",level=56,min=47,pre={3961},giver="Linken",gx=44.7,gy=8.1,zoneId=490,},
 [4005]={id=4005,name="Aquementas",level=54,min=47,pre={4084},giver="Eridan Bluewind",gx=51.4,gy=81.5,zoneId=361,},
 [4084]={id=4084,name="Silver Heart",level=54,min=47,pre={3942},giver="Eridan Bluewind",gx=51.4,gy=81.5,zoneId=361,},
 [5083]={id=5083,name="Winterfall Firewater",level=56,min=52,pre={},giver="",},
 [5084]={id=5084,name="Falling to Corruption",level=56,min=52,pre={5083},giver="Donova Snowden",gx=31.3,gy=45.2,zoneId=618,},
 [5085]={id=5085,name="Mystery Goo",level=56,min=52,pre={5084},giver="",},
 [5086]={id=5086,name="Toxic Horrors",level=56,min=52,pre={5085},giver="Donova Snowden",gx=31.3,gy=45.2,zoneId=618,},
 [5087]={id=5087,name="Winterfall Runners",level=57,min=52,pre={5086},giver="Donova Snowden",gx=31.3,gy=45.2,zoneId=618,},
 [5121]={id=5121,name="High Chief Winterfall",level=59,min=52,pre={5087},giver="Donova Snowden",gx=31.3,gy=45.2,zoneId=618,},
}
function ns.ChainFor(id)
 local result,visiting,added={},{},{}
 local function walk(questID)
  if added[questID] or visiting[questID] then return end
  local step=ns.chainSteps[questID]
  if not step then return end
  visiting[questID]=true
  for _,parent in ipairs(step.pre or {}) do walk(parent) end
  visiting[questID]=nil
  added[questID]=true
  result[#result+1]=step
 end
 walk(id)
 return result
end
