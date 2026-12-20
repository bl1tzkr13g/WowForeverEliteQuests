local _, ns = ...
-- The Crown of Will: 495 (optional breadcrumb) -> 518 -> 519 -> 520 -> 521.
-- Crushridge: 500 -> 504. Perenolde Tiara (543) has no prerequisite.
ns.chainSteps = ns.chainSteps or {}
ns.chainSteps[495]={id=495,name="The Crown of Will (breadcrumb)",level=39,min=34,pre={},giver="Sharlindra",pickup="Undercity",gx=57.6,gy=93.8}
ns.chainSteps[500]={id=500,name="Crushridge Bounty",level=36,min=30,pre={},giver="Marshal Redpath",pickup="Southshore, Hillsbrad Foothills",gx=49.5,gy=58.7}
ns.chainSteps[504]={id=504,name="Crushridge Warmongers",level=40,min=30,pre={500},giver="Marshal Redpath",pickup="Southshore, Hillsbrad Foothills",gx=49.5,gy=58.7}
ns.chainSteps[518]={id=518,name="The Crown of Will (Maulers)",level=39,min=34,pre={},giver="Melisara",pickup="Tarren Mill, Hillsbrad Foothills",gx=62.6,gy=20.7}
ns.chainSteps[519]={id=519,name="The Crown of Will (Lieutenants)",level=41,min=34,pre={518},giver="Melisara",pickup="Tarren Mill, Hillsbrad Foothills",gx=62.6,gy=20.7}
ns.chainSteps[520]={id=520,name="The Crown of Will (Mug'thol)",level=43,min=34,pre={519},giver="Melisara",pickup="Tarren Mill, Hillsbrad Foothills",gx=62.6,gy=20.7}
ns.chainSteps[521]={id=521,name="The Crown of Will (delivery)",level=43,min=34,pre={520},giver="Melisara",pickup="Tarren Mill, Hillsbrad Foothills",gx=62.6,gy=20.7}
ns.chainSteps[543]={id=543,name="The Perenolde Tiara",level=40,min=30,pre={},giver="Count Remington Ridgewell",pickup="Stormwind City",gx=76.9,gy=47.8}

-- Additional Alterac chains (some prerequisites occur outside Alterac).
ns.chainSteps[533]={id=533,name="Infiltration of Durnholde",level=34,min=29,pre={498},giver="Krusk",pickup="Tarren Mill, Hillsbrad Foothills"}
ns.chainSteps[503]={id=503,name="Gol'dir",level=36,min=29,pre={533},giver="Krusk",pickup="Tarren Mill, Hillsbrad Foothills"}
ns.chainSteps[506]={id=506,name="Blackmoore's Legacy",level=36,min=29,pre={503},giver="Gol'dir",pickup="Durnholde Keep, Hillsbrad Foothills"}
ns.chainSteps[507]={id=507,name="Lord Aliden Perenolde",level=42,min=29,pre={506},giver="Krusk",pickup="Tarren Mill, Hillsbrad Foothills"}
ns.chainSteps[508]={id=508,name="Taretha's Gift",level=40,min=29,pre={507},giver="Elysa",pickup="Dandred's Fold, Alterac Mountains",gx=39.3,gy=14.3}
ns.chainSteps[522]={id=522,name="Assassin's Contract",level=38,min=30,pre={},giver="Dropped contract",pickup="Syndicate camps"}
ns.chainSteps[523]={id=523,name="Baron's Demise",level=40,min=30,pre={522},giver="Magistrate Henry Maleb",pickup="Southshore, Hillsbrad Foothills",gx=48.1,gy=59.1}
ns.chainSteps[549]={id=549,name="WANTED: Syndicate Personnel",level=22,min=17,pre={},giver="Wanted poster",pickup="Tarren Mill, Hillsbrad Foothills"}
ns.chainSteps[566]={id=566,name="WANTED: Baron Vardus",level=40,min=35,pre={549},giver="Wanted poster",pickup="Tarren Mill, Hillsbrad Foothills"}
ns.chainSteps[511]={id=511,name="Encrypted Letter",level=34,min=30,pre={},giver="Syndicate loot",pickup="Alterac Mountains"}
ns.chainSteps[514]={id=514,name="Letter to Stormpike",level=34,min=30,pre={511},giver="Loremaster Dibbs",pickup="Southshore, Hillsbrad Foothills"}
ns.chainSteps[525]={id=525,name="Further Mysteries",level=34,min=30,pre={514},giver="Prospector Stormpike",pickup="Ironforge"}
ns.chainSteps[537]={id=537,name="Dark Council",level=40,min=30,pre={525},giver="Magistrate Henry Maleb",pickup="Southshore, Hillsbrad Foothills",gx=48.1,gy=59.1}
ns.chainSteps[96781]={id=96781,name="What's the Big Idea?",level=36,min=24,pre={6681},giver="Myrokos Silentform",pickup="Ravenholdt Manor"}
ns.chainSteps[96782]={id=96782,name="Covert Extraction",level=36,min=24,pre={96781},giver="Myrokos Silentform",pickup="Ravenholdt Manor"}
