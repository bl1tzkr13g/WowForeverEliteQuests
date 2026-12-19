local _, ns = ...
-- Only quest IDs independently checked as Type: Elite on WoW Forever sources.
-- Every other record stays in research files but is hidden from the live browser.
-- Do not infer quest type from elite creature rank, zone, or quest name.
ns.confirmedEliteIDs = {
 [3962]=true, -- It's Dangerous to Go Alone
 [969]=true,  -- Luck Be With You
 [5121]=true, -- High Chief Winterfall
}
function ns.IsConfirmedElite(r)
 return type(r)=="table" and type(r.id)=="number" and ns.confirmedEliteIDs[r.id]==true
end
