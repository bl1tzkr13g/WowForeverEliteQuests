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
