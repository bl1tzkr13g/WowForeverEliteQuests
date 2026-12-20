local _, ns = ...
-- Corrected recursive Silverpine prerequisite steps from ForeverGuide QuestDB.
-- Loaded after Chains.lua to supplement/replace individual chain records.
ns.chainSteps = ns.chainSteps or {}
ns.chainSteps[421]={id=421,name="Prove Your Worth",level=10,min=12,pre={},giver="Dalar Dawnweaver",gx=44.2,gy=39.8,}
ns.chainSteps[422]={id=422,name="Arugal's Folly",level=11,min=9,pre={421},giver="Dalar Dawnweaver",gx=44.2,gy=39.8,}
ns.chainSteps[423]={id=423,name="Arugal's Folly",level=14,min=9,pre={422},giver="Dalar Dawnweaver",gx=44.2,gy=39.8,}
ns.chainSteps[424]={id=424,name="Arugal's Folly",level=15,min=9,pre={423},giver="Dalar Dawnweaver",gx=44.2,gy=39.8,}
ns.chainSteps[99]={id=99,name="Arugal's Folly",level=15,min=9,pre={424},giver="Dalar Dawnweaver",gx=44.2,gy=39.8,}
ns.chainSteps[447]={id=447,name="A Recipe For Death",level=12,min=9,pre={},giver="Apothecary Renferrel",gx=42.8,gy=40.9,}
ns.chainSteps[450]={id=450,name="A Recipe For Death",level=15,min=9,pre={447},giver="Master Apothecary Faranell",gx=48.8,gy=69.3,}
ns.chainSteps[452]={id=452,name="Pyrewood Ambush",level=15,min=12,pre={},giver="Deathstalker Faerleia",gx=46.5,gy=74.4,}
ns.chainSteps[437]={id=437,name="The Dead Fields",level=14,min=10,pre={},giver="High Executor Hadrec",gx=43.4,gy=40.9,}
ns.chainSteps[438]={id=438,name="The Decrepit Ferry",level=16,min=10,pre={437},giver="High Executor Hadrec",gx=43.4,gy=40.9,}
ns.chainSteps[439]={id=439,name="Rot Hide Clues",level=16,min=10,pre={438},giver="Unknown",}
ns.chainSteps[443]={id=443,name="Rot Hide Ichor",level=17,min=10,pre={439},giver="High Executor Hadrec",gx=43.4,gy=40.9,}
ns.chainSteps[444]={id=444,name="Rot Hide Origins",level=17,min=10,pre={443},giver="Apothecary Renferrel",gx=42.8,gy=40.9,}
ns.chainSteps[446]={id=446,name="Thule Ravenclaw",level=16,min=10,pre={444},giver="Bethor Iceshard",gx=84.1,gy=17.5,}
ns.chainSteps[448]={id=448,name="Report to Hadrec",level=16,min=10,pre={446},giver="Apothecary Renferrel",gx=42.8,gy=40.9,}
ns.chainSteps[442]={id=442,name="Assault on Fenris Isle",level=24,min=10,pre={448},giver="High Executor Hadrec",gx=43.4,gy=40.9,}
ns.chainSteps[95884]={id=95884,name="The Offering Stone",level=23,min=20,pre={},giver="Unknown",}
ns.chainSteps[95883]={id=95883,name="The Tortured Soul",level=23,min=20,pre={95884},giver="Unknown",}
ns.chainSteps[95885]={id=95885,name="The Offering of Blood",level=23,min=20,pre={95883},giver="Unknown",}
ns.chainSteps[91858]={id=91858,name="Diplomatic Incident",level=22,min=18,pre={},giver="Danitha Morr",gx=22.1,gy=44.7,}
ns.chainSteps[91859]={id=91859,name="A Curious Pair",level=22,min=18,pre={91858},giver="Trevan Rol",gx=43.4,gy=41.1,}
ns.chainSteps[91860]={id=91860,name="A Grim Fate",level=22,min=18,pre={91859},giver="Deathguard Baldren",gx=45.8,gy=41.9,}
ns.chainSteps[91861]={id=91861,name="Into Fenris Keep",level=22,min=18,pre={91860},giver="Unknown",}
ns.chainSteps[91862]={id=91862,name="Lumina Windsinger",level=22,min=18,pre={91861},giver="Lumina Windsinger",gx=65.6,gy=23.3,}
ns.chainSteps[96204]={id=96204,name="The Windshaper's Wrath",level=22,min=18,pre={91862},giver="Lumina Windsinger",gx=65.6,gy=23.3,}
ns.chainSteps[95034]={id=95034,name="The Debt",level=24,min=18,pre={96204},giver="Lumina Windsinger",gx=43.4,gy=41,}
ns.chainSteps[95036]={id=95036,name="A Moon-Kissed Blade",level=25,min=20,pre={95034},giver="Lumina Windsinger",gx=43.4,gy=41,}
ns.chainSteps[95111]={id=95111,name="An Underrated Talent",level=25,min=20,pre={95036},giver="Trevan Rol",gx=43.4,gy=41.1,}
ns.chainSteps[95125]={id=95125,name="Ott's Masterwork",level=25,min=20,pre={95111},giver="Ott",gx=60.4,gy=26.2,}
ns.chainSteps[95126]={id=95126,name="The Moonsilver Blade",level=25,min=20,pre={95125},giver="Ott",gx=60.4,gy=26.2,}
ns.chainSteps[95140]={id=95140,name="Old Fire-Eye",level=26,min=20,pre={95126},giver="Lumina Windsinger",gx=43.4,gy=41,}
