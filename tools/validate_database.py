#!/usr/bin/env python3
"""Static Forever Elite Quests database validation. Python 3, stdlib only.
Run from repo root: python3 tools/validate_database.py
Optional: --source-dir /path/to/ForeverGuide/Data
Never interprets QuestDB flags=8 as proof of Elite status.
"""
import argparse, collections, json, pathlib, re, subprocess, sys

def quest_source(path):
    text=path.read_text(encoding="utf-8")
    return {int(m.group(1)):m.group(2) for m in re.finditer(r'^\[(\d+)\]=\[\[(.*)\]\],?$',text,re.M)}

def record_chunks(src):
    """Read balanced Lua record constructors, including multiline fields."""
    for m in re.finditer(r"(?m)^\s*\{\s*id\s*=\s*\d+\b", src):
        start=src.index("{",m.start(),m.end())
        depth=0
        quote=None
        escaped=False
        for i in range(start,len(src)):
            ch=src[i]
            if quote:
                if escaped: escaped=False
                elif ch=="\\": escaped=True
                elif ch==quote: quote=None
                continue
            if ch in ('"', "'"): quote=ch
            elif ch=="{": depth+=1
            elif ch=="}":
                depth-=1
                if depth==0:
                    yield src.count("\n",0,start)+1,src[start:i+1]
                    break
        else: raise ValueError("unclosed Lua record constructor")

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--source-dir",type=pathlib.Path)
    ap.add_argument("--output",type=pathlib.Path,default=pathlib.Path("VALIDATION_RESULTS.json"))
    ap.add_argument("--lua", help="Optional Lua interpreter for actual TOC data loading and visibility checks (e.g. lua5.4 or texlua)")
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
        if not (path.startswith("Zones/") and not path.endswith("Chains.lua")) and path not in ("Candidates.lua","EliteIndexBatch.lua","WowheadElite.lua","CoverageBatch.lua","Data.lua"):
            continue
        for line_no,line in record_chunks(src):
            mid=re.search(r'\bid\s*=\s*(\d+)',line)
            zone=re.search(r'\bzone\s*=\s*"([^"]+)"',line)
            name=re.search(r'\bname\s*=\s*"((?:\\.|[^"\\])*)"',line)
            if not mid: continue
            item=dict(id=int(mid.group(1)),zone=zone.group(1) if zone else None,name=name.group(1).replace('\\\"','"').replace('\\\\','\\') if name else None,file=path,line=line_no,raw=line)
            records.append(item)
            if "\\\\\"" in line:
                issue("error","invalid_lua_quote_escape",path,f"line {line_no}, quest {item['id']}: double-backslash quote breaks Lua string")
            if not zone or not name: issue("warning","missing_required_field",path,f"line {line_no}, quest {item['id']}")
            if "eliteArea" in line and re.search(r'unverified|not confirmed|rank unverified|no elite combat|reagent turn-in|noncombat',line,re.I):
                issue("review","unverified_elite_area",path,f"line {line_no}, quest {item['id']}")
            if not re.search(r'\b(level|min)\s*=',line):
                issue("review","missing_level_metadata",path,f"line {line_no}, quest {item['id']}")
    # Review pickup/objective coverage after source-backed pickup batches are loaded.
    # The batch files augment missing fields at runtime; avoid counting them as absent.
    pickup_by_id=set()
    for path,src in loaded:
        if re.fullmatch(r"PickupBatch\d+\.lua",path) or path=="SupplementalPickupBatch.lua":
            pickup_by_id.update(int(x) for x in re.findall(r"\[(\d+)\]\s*=\s*\{giver=",src))
    object_starter_ids=set()
    for path,src in loaded:
        if path=="ObjectStarterBatch.lua":
            object_starter_ids.update(int(x) for x in re.findall(r"\[(\d+)\]\s*=\s*\{giver=",src))
    item_starter_ids=set()
    item_waypoint_ids=set()
    for path,src in loaded:
        if path=="ItemStarterBatch.lua":
            item_starter_ids.update(int(x) for x in re.findall(r"\[(\d+)\]\s*=\s*\{giver=",src))
            item_waypoint_ids.update(int(x) for x in re.findall(r"\[(\d+)\]\s*=\s*\{giver=[^\n]*?gx=[\d.]+,gy=[\d.]+",src))
    for rec in records:
        raw=rec["raw"]
        has_giver=bool(re.search(r'\bgiver\s*=\s*"[^"]+"',raw)) or rec["id"] in pickup_by_id or rec["id"] in object_starter_ids or rec["id"] in item_starter_ids
        has_pickup=bool(re.search(r'\bgx\s*=\s*[\d.]+',raw) and re.search(r'\bgy\s*=\s*[\d.]+',raw)) or rec["id"] in pickup_by_id or rec["id"] in object_starter_ids or rec["id"] in item_waypoint_ids
        if rec["id"] in item_starter_ids and rec["id"] not in item_waypoint_ids:
            issue("review","item_starter_waypoint_unverified",rec["file"],f"quest {rec['id']}: item start confirmed; physical source waypoint not verified")
        if not has_giver or not has_pickup:
            issue("review","pickup_metadata_incomplete",rec["file"],f"quest {rec['id']}: giver={has_giver}, coordinates={has_pickup}")
        if not re.search(r'\bx\s*=\s*[\d.]+',raw) or not re.search(r'\by\s*=\s*[\d.]+',raw):
            issue("review","objective_coordinates_missing",rec["file"],f"quest {rec['id']}: objective waypoint not mapped")
        for field in ("gx","gy","x","y"):
            match=re.search(r"\b"+field+r"\s*=\s*([\d.]+)",raw)
            if match and not 0 <= float(match.group(1)) <= 100:
                issue("error","invalid_coordinate",rec["file"],f"quest {rec['id']}: {field}={match.group(1)}")
    for path,src in loaded:
        if not re.fullmatch(r"PickupBatch\d+\.lua",path):continue
        for line in src.splitlines():
            if not re.match(r"\s*\[\d+\]\s*=\s*\{giver=",line):continue
            for field in ("gx","gy"):
                match=re.search(r"\b"+field+r"\s*=\s*([\d.]+)",line)
                if match and not 0 <= float(match.group(1)) <= 100:
                    issue("error","invalid_pickup_coordinate",path,f"{line[:70]}: {field}={match.group(1)}")
    keys=collections.defaultdict(list)
    for r in records:keys[(r["id"],r["zone"])].append(r)
    for (id,zone),rows in keys.items():
        if len(rows)>1:issue("warning","duplicate_id_zone",", ".join(r["file"] for r in rows),f"{id} in {zone}; first record wins")
    elite=(root/"EliteOnly.lua").read_text(encoding="utf-8")
    allow=[int(i) for i in re.findall(r'\[(\d+)\]\s*=\s*true',elite)]
    for id,n in collections.Counter(allow).items():
        if n>1:issue("warning","duplicate_allowlist_id","EliteOnly.lua",f"{id} appears {n} times")
    ids={r["id"] for r in records}
    # Independent coverage ledger: source QuestDB flags are NOT elite proof.
    # Every externally confirmed elite quest must be represented in a loaded file.
    ledger_path=root/"verified_elite_quests.json"
    verified_elite=[]
    if ledger_path.is_file():
        ledger=json.loads(ledger_path.read_text(encoding="utf-8"))
        verified_elite=ledger.get("quests",[])
        for entry in verified_elite:
            qid=entry["id"]
            if qid not in ids:
                issue("error","verified_elite_missing","verified_elite_quests.json",
                      f"externally confirmed elite quest {qid} ({entry.get('name','')}) has no loaded record")
            if qid not in set(allow):
                issue("error","verified_elite_missing_allowlist","EliteOnly.lua",
                      f"externally confirmed elite quest {qid} lacks strict allowlist membership")
            if not entry.get("source"):
                issue("warning","verified_elite_missing_source","verified_elite_quests.json",
                      f"quest {qid} has no independent evidence URL")
    chains=(root/"Chains.lua").read_text(encoding="utf-8")
    chainids={int(i) for i in re.findall(r'\[(\d+)\]\s*=\s*\{\s*id\s*=',chains)}
    # Other chain files use both ns.chainSteps[id] and list-driven local steps.
    for path,src in loaded:
        if "Chains.lua" in path and path!="Chains.lua":
            chainids.update(int(i) for i in re.findall(r'\{\s*(\d+)\s*,',src))
            chainids.update(int(i) for i in re.findall(r'\[(\d+)\]\s*=\s*\{\s*id\s*=',src))
            chainids.update(int(i) for i in re.findall(r'\{\s*id\s*=\s*(\d+)',src))
    # Allowlisted prerequisite/turn-in steps may intentionally be chain-only.
    # Still flag any allowlisted ID that is absent from both outdoor records and chains.
    chain_only_allowlist=sorted((set(allow)-ids)&chainids)
    for id in sorted(set(allow)-ids-chainids):
        issue("review","allowlist_without_zone_or_chain","EliteOnly.lua",f"quest {id} has neither outdoor record nor chain metadata")
    # Independent full Wowhead listing snapshot: every exact ID must be accounted for.
    coverage_path=root/"wowhead_elite_audit.json"
    coverage={}
    actual_visible=set()
    if not coverage_path.is_file():
        issue("error","missing_full_elite_audit",str(coverage_path),"Full source snapshot missing")
    else:
        audit=json.loads(coverage_path.read_text(encoding="utf-8"))
        entries=audit.get("quests",[])
        counts=collections.Counter(row["id"] for row in entries)
        if len(entries)!=audit.get("listed_count") or len(counts)!=len(entries):
            issue("error","invalid_full_elite_audit",str(coverage_path),"Source count mismatch or duplicate quest IDs")
        eligible={"already_visible","restored_visibility","added_outdoor"}
        valid=eligible|{"chain_or_turnin_only","outside_outdoor_scope","availability_review","event_or_repeatable_review","above_quest_level_scope"}
        for row in entries:
            qid=row["id"]
            disposition=row.get("disposition")
            if disposition not in valid or not row.get("reason") or not row.get("source"):
                issue("error","undisposed_elite_id",str(coverage_path),f"Quest {qid} lacks a valid disposition, reason or source")
                continue
            if disposition in eligible:
                if qid not in ids:
                    issue("error","listing_record_missing",str(coverage_path),f"Quest {qid} must have a loaded outdoor record")
                if qid not in allow:
                    issue("error","listing_allowlist_missing","EliteOnly.lua",f"Quest {qid} must be allowlisted")
            elif disposition=="chain_or_turnin_only" and qid not in chainids:
                issue("error","listing_chain_missing",str(coverage_path),f"Quest {qid} must be tracked as chain metadata")
        expected={row["id"] for row in entries if row.get("disposition") in eligible}
        coverage={"source_count":len(entries),"expected_visible":len(expected),
                  "dispositions":dict(collections.Counter(row.get("disposition") for row in entries))}
        if args.lua:
            proc=subprocess.run([args.lua,"tools/validate_elite_runtime.lua"],cwd=root,text=True,capture_output=True)
            if proc.returncode:
                issue("error","lua_runtime_failure","tools/validate_elite_runtime.lua",proc.stderr or proc.stdout)
            else:
                actual_visible={int(line.split("|")[1]) for line in proc.stdout.splitlines() if line.startswith("VISIBLE|")}
                listed=set(counts)
                for qid in sorted(expected-actual_visible):
                    issue("error","runtime_elite_hidden",str(coverage_path),f"Quest {qid} is not eligible for display after TOC load")
                for qid in sorted((actual_visible&listed)-expected):
                    issue("error","runtime_out_of_scope_elite",str(coverage_path),f"Quest {qid} is visible despite its audit disposition")
                coverage["runtime_visible_listed_count"]=len(actual_visible&listed)
    # Legacy ID-less seeds are research notes, not confirmed coverage.
    seed_src=(root/"Data.lua").read_text(encoding="utf-8")
    for line in seed_src.splitlines():
        if re.match(r"\s*\{zone=",line) and "elite=true" in line and not re.search(r"\bid\s*=\s*\d+",line):
            issue("review","idless_seed_requires_resolution","Data.lua",line.strip().split("name=",1)[-1].split(",")[0])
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
                    if re.search(r"(?:^|,)sobj=\{",q) and r["id"] not in object_starter_ids:
                        issue("review","object_starter_needs_review",r["file"],f"{r['id']}: QuestDB sobj=; verify actual object starter and coordinates")
                    for field,sourcefield in (("level","lvl"),("min","req")):
                        actual=re.search(r"\b"+field+r"\s*=\s*(\d+)",r["raw"])
                        upstream=re.search(r"(?:^|,)"+sourcefield+r"=(\d+)(?:,|$)",q)
                        if actual and upstream and int(actual.group(1))!=int(upstream.group(1)):
                            issue("review","quest_"+field+"_mismatch",r["file"],f"{r['id']}: addon {field}={actual.group(1)} upstream {sourcefield}={upstream.group(1)}")
                    if r["name"] and source_name and r["name"].casefold()!=source_name.casefold():
                        issue("review","quest_name_mismatch",r["file"],f"{r['id']}: {r['name']} != {source_name}")
        else:issue("error","missing_upstream_file",str(qpath),"QuestDB.lua not found")
        if not npath.is_file():issue("error","missing_upstream_file",str(npath),"NpcDB.lua not found")
    else:
        issue("review","upstream_not_supplied","ForeverGuide","Run --source-dir to validate quest existence and names against a local QuestDB; NPC ranks require objective-level review")
    result={"scope":"static loaded addon records; not a full in-game quest/objective verification",
            "loaded_lua_files":len(loaded),"records_parsed":len(records),
            "unique_quest_ids":len(ids),"verified_elite_ledger_entries":len(verified_elite),"curated_zone_records":sum(r["file"].startswith("Zones/") for r in records),"provisional_seed_records":sum(not r["file"].startswith("Zones/") for r in records),"allowlist_entries":len(allow),
            "allowlist_unique":len(set(allow)),"chain_only_allowlist_ids":chain_only_allowlist,"chain_ids_detected":len(chainids),
            "elite_listing_coverage":coverage,"issues_by_code":dict(collections.Counter(i["code"] for i in issues)),
            "issues":issues}
    args.output.write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:v for k,v in result.items() if k!="issues"},indent=2))
    for item in issues:
        if item["code"]=="pickup_metadata_incomplete":
            print("MISSING PICKUP "+item["file"]+": "+item["detail"])
        if item["code"] in ("quest_name_mismatch","quest_level_mismatch","quest_min_mismatch","object_starter_needs_review","allowlist_without_zone_or_chain"):
            print("REVIEW {}: {}: {}".format(item["code"],item["file"],item["detail"]))
    if any(i["severity"]=="error" for i in issues):sys.exit(1)

if __name__=="__main__":main()
