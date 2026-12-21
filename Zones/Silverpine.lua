local _, ns = ...
-- Silverpine Forest: quests explicitly marked Elite on Wowhead Forever.
-- Normal quests are represented in prerequisite chains, not as standalone Elite entries.
ns.AddRecords({
 {id=424,level=15,min=9,name="Arugal's Folly",zone="Silverpine Forest",subzone="Pyrewood Village",questType="eliteArea",notes="Kill Grimson the Pale; prerequisite Arugal's Folly (423), follow-up (99)."},
 {id=435,level=11,min=10,name="Escorting Erland",zone="Silverpine Forest",subzone="Ivar Patch — northern road",questType="eliteArea",notes="Escort Erland outdoors; enemy rank unverified."},
 {id=530,level=20,min=10,name="A Husband's Revenge",zone="Silverpine Forest",subzone="Pyrewood outskirts",questType="eliteArea",notes="Kill Valdred Moray; requires 441; target rank unverified."},

 {id=99,name="Arugal's Folly",level=15,min=9,zone="Silverpine Forest",subzone="Pyrewood Village",giver="Dalar Dawnweaver",pickup="The Sepulcher",gx=44.2,gy=39.8,faction="Horde",notes="Collect six Pyrewood Shackles. Prerequisites: Prove Your Worth and the preceding Arugal's Folly steps."},
 {id=450,name="A Recipe For Death",level=15,min=9,zone="Silverpine Forest",subzone="Pyrewood Village Inn",giver="Master Apothecary Faranell",pickup="Undercity",gx=48.8,gy=69.3,faction="Horde",notes="Collect Apothecary Berard's journal in the Pyrewood Village Inn and return it to Apothecary Renferrel at the Sepulcher. Pickup coordinates refer to Undercity, not Silverpine."},
 {id=452,name="Pyrewood Ambush",level=15,min=12,zone="Silverpine Forest",subzone="Pyrewood Village",giver="Deathstalker Faerleia",pickup="Pyrewood Village",gx=46.5,gy=74.4,x=46.5,y=74.4,faction="Horde",notes="Defend Deathstalker Faerleia against waves of the Pyrewood Council."},
 {id=442,name="Assault on Fenris Isle",level=24,min=10,zone="Silverpine Forest",subzone="Fenris Isle",giver="High Executor Hadrec",pickup="The Sepulcher",gx=43.4,gy=40.9,faction="Horde",notes="Defeat Thule Ravenclaw and return his head. Requires the preceding Rot Hide / Fenris Isle chain ending in Report to Hadrec."},
 {id=95885,name="The Offering of Blood",level=23,min=20,zone="Silverpine Forest",subzone="Beren's Peril cave",giver="Offering Stone",pickup="Beren's Peril cave",x=58.2,y=69.8,notes="Find the Note Scrap on undead, locate the Offering Stone (cave entrance approx. 60.6,72.3), collect a Tortured Soul, use it at the altar and defeat the summoned Elite."},
 {id=95140,name="Old Fire-Eye",level=26,min=20,zone="Silverpine Forest",subzone="South of Pyrewood — Gilneas Gate",giver="Lumina Windsinger",pickup="The Sepulcher",gx=43.4,gy=41,x=47.2,y=83.1,faction="Horde",class="PALADIN",notes="Undead Paladin class quest. Use the Moonsilver Blade on Old Fire-Eye; the elite patrols near the Gilneas gates, roughly 47-52,83-89."},
})
