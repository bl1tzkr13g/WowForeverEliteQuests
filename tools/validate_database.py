#!/usr/bin/env python3
"""Static Forever Elite Quests database validation. Python 3, stdlib only.
Run from repo root: python3 tools/validate_database.py
Optional: --source-dir /path/to/ForeverGuide/Data
Never interprets QuestDB flags=8 as proof of Elite status.
"""
import argparse, collections, json, pathlib, re, sys

def quest_source(path):
    text=path.read_text(encoding="utf-8")
    return {int(m.group(1)):m.group(2) for m in re.finditer(r'^\[(\d+)\]=\[\[(.*)\]\],?$',text,re.M)}

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--source-dir",type=pathlib.Path)
    ap.add_argument("--output",type=pathlib.Path,default=pathlib.Path("VALIDATION_RESULTS.json"))
    args=ap.parse_args()
    root=pathlib.Path(__file__).resolve().parents[1]
    toc=(root/"ForeverEliteQuests.toc").read_text(encoding="utf-8")
    paths=[s.strip() for s in toc.splitlines() if s.strip().endswith(".lua")]
    issues=[]
    def issue(severity,code,file,detail):
        issues.append(dict(severity=severity,code=code,file=file,detail=detail))
    loaded=[]
    for path in paths:
        p=root/path
        if not p.is_file():
            issue("error","missing_toc_file",path,"TOC references nonexistent file")
        else: loaded.append((path,p.read_text(encoding="utf-8")))
    records=[]
    for path,src in loaded:
        if not (path.startswith("Zones/") and not path.endswith("Chains.lua")) and path not in ("Candidates.lua","EliteIndexBatch.lua","WowheadElite.lua"):
            continue
        for line_no,line in enumerate(src.splitlines(),1):
            if not re.search(r'\{\s*id\s*=\s*\d+',line): continue
            mid=re.search(r'\bid\s*=\s*(\d+)',line)
            zone=re.search(r'\bzone\s*=\s*"([^"]+)"',line)
            name=re.search(r'\bname\s*=\s*"((?:\\.|[^"\\])*)"',line)
            if not mid: continue
            item=dict(id=int(mid.group(1)),zone=zone.group(1) if zone else None,name=name.group(1).replace('\\\"','"').replace('\\\\','\\') if name else None,file=path,line=line_no)
            records.append(item)
            if not zone or not name: issue("warning","missing_required_field",path,f"line {line_no}, quest {item['id']}")
            if "eliteArea" in line and re.search(r'unverified|not confirmed|rank unverified|no elite combat|reagent turn-in|noncombat',line,re.I):
                issue("review","unverified_elite_area",path,f"line {line_no}, quest {item['id']}")
            if not re.search(r'\b(level|min)\s*=',line):
                issue("review","missing_level_metadata",path,f"line {line_no}, quest {item['id']}")
    keys=collections.defaultdict(list)
    for r in records:keys[(r["id"],r["zone"])].append(r)
    for (id,zone),rows in keys.items():
        if len(rows)>1:issue("warning","duplicate_id_zone",", ".join(r["file"] for r in rows),f"{id} in {zone}; first record wins")
    elite=(root/"EliteOnly.lua").read_text(encoding="utf-8")
    allow=[int(i) for i in re.findall(r'\[(\d+)\]\s*=\s*true',elite)]
    for id,n in collections.Counter(allow).items():
        if n>1:issue("warning","duplicate_allowlist_id","EliteOnly.lua",f"{id} appears {n} times")
    ids={r["id"] for r in records}
    chains=(root/"Chains.lua").read_text(encoding="utf-8")
    chainids={int(i) for i in re.findall(r'\[(\d+)\]\s*=\s*\{\s*id\s*=',chains)}
    # Other chain files use both ns.chainSteps[id] and list-driven local steps.
    for path,src in loaded:
        if "Chains.lua" in path and path!="Chains.lua":
            chainids.update(int(i) for i in re.findall(r'\{\s*(\d+)\s*,',src))
            chainids.update(int(i) for i in re.findall(r'\[(\d+)\]\s*=\s*\{\s*id\s*=',src))
    # Allowlisted prerequisite/turn-in steps may intentionally be chain-only.
    # Still flag any allowlisted ID that is absent from both outdoor records and chains.
    chain_only_allowlist=sorted((set(allow)-ids)&chainids)
    for id in sorted(set(allow)-ids-chainids):
        issue("review","allowlist_without_zone_or_chain","EliteOnly.lua",f"quest {id} has neither outdoor record nor chain metadata")
    if args.source_dir:
        qpath=args.source_dir/"QuestDB.lua"
        npath=args.source_dir/"NpcDB.lua"
        if qpath.is_file():
            quests=quest_source(qpath)
            for r in records:
                q=quests.get(r["id"])
                if q is None:issue("review","missing_upstream_quest",r["file"],f"{r['id']} not found in supplied QuestDB")
                else:
                    # Lua quest strings can contain escaped quotes (e.g. WANTED: \\"Hogger\\" ).
                    name_match=re.search(r'\bn="((?:\\.|[^"\\])*)"',q)
                    source_name=name_match.group(1).replace('\\"','"').replace('\\\\','\\') if name_match else None
                    if r["name"] and source_name and r["name"].casefold()!=source_name.casefold():
                        issue("review","quest_name_mismatch",r["file"],f"{r['id']}: {r['name']} != {source_name}")
        else:issue("error","missing_upstream_file",str(qpath),"QuestDB.lua not found")
        if not npath.is_file():issue("error","missing_upstream_file",str(npath),"NpcDB.lua not found")
    else:
        issue("review","upstream_not_supplied","ForeverGuide","Run --source-dir to validate quest existence and names against a local QuestDB; NPC ranks require objective-level review")
    result={"scope":"static loaded addon records; not a full in-game quest/objective verification",
            "loaded_lua_files":len(loaded),"records_parsed":len(records),
            "unique_quest_ids":len(ids),"allowlist_entries":len(allow),
            "allowlist_unique":len(set(allow)),"chain_only_allowlist_ids":chain_only_allowlist,"chain_ids_detected":len(chainids),
            "issues_by_code":dict(collections.Counter(i["code"] for i in issues)),
            "issues":issues}
    args.output.write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:v for k,v in result.items() if k!="issues"},indent=2))
    for item in issues:
        if item["code"] in ("quest_name_mismatch","allowlist_without_zone_or_chain"):
            print("REVIEW {}: {}: {}".format(item["code"],item["file"],item["detail"]))
    if any(i["severity"]=="error" for i in issues):sys.exit(1)

if __name__=="__main__":main()
