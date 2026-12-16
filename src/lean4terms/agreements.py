"""Inspect compiled contract objects. Metadata locates rules, never supplies missing rules."""
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import json
import re
import subprocess

from . import inventory, studies
from .corpus import ROOT, digest
from .studies import load, module_path, require

REGISTRY = load(inventory.HOME / "agreements.json")
COMBINATIONS = load(inventory.HOME / "combinations.json")


def namespace(key):
    path, = [p for p, row in studies.CATALOG.items() if row["alias"] == key]
    return "Lean4Terms.Corporations." + path.replace("/", ".")


def structure():
    """Every entry point stands alone, with its own registered property module."""
    audited = set()
    require(set(inventory.PILOTS) <= REGISTRY.keys(), "Missing pilot agreement")
    for key, row in REGISTRY.items():
        ns = namespace(key)
        root = ns + ".Agreement"
        allowed = ("Lean4Terms.Foundations.", "Lean4Terms.Domains.", ns + ".")
        for module, body in studies.sources(root).items():
            require(module.startswith(allowed), "Unexpected agreement dependency " + module)
            for name in re.findall(r"^import\s+(\S+)", body, re.M):
                require(name == "Std" or name.startswith(allowed), "Forbidden import " + name)
        proof = row["module"]
        files = studies.sources(proof)
        names = re.findall(r"^theorem (\w+)", files[proof], re.M)
        require(proof.startswith("Lean4Terms.Analysis.") and root in files and
                all(m == proof or m.startswith(allowed) for m in files) and
                "witnesses" in names and len(names) == len(set(names)) and
                set(names) == row["proofs"].keys(), "Agreement registry " + key)
        audited.add(module_path(proof).relative_to(ROOT).as_posix())
    require(len(audited) == len(REGISTRY), "Duplicate agreement proof module")
    for module, claims in COMBINATIONS.items():
        file = module_path(module)
        names = re.findall(r"^theorem (\w+)", file.read_text(encoding="utf-8"), re.M)
        require(module.startswith("Lean4Terms.Analysis.") and claims and
                len(names) == len(claims) and set(names) == claims.keys(), "Combination registry")
        for links in claims.values():
            keys = {x.split(".")[0] for x in links}
            require(len(keys) >= 2 and keys <= REGISTRY.keys(), "Missing editions in " + module)
        audited.add(file.relative_to(ROOT).as_posix())
    return audited


EXPORT = """open Lean Lean4Terms.Agreements
def label {α : Type} [Repr α] (x : α) : String :=
  (((reprStr x).splitOn ".").getLast!).replace "«" "" |>.replace "»" ""
def exportRule (r : Rule) : Json := Json.mkObj [
  ("actor", toJson (label r.actor)), ("force", toJson (label r.force)),
  ("counterpart", toJson (label r.counterpart)), ("action", toJson (label r.action)),
  ("way", toJson (label r.way)), ("reading", toJson (label r.reading)),
  ("required", toJson (r.gate.required.map label)), ("excluded", toJson (r.gate.excluded.map label)),
  ("any_of", toJson (r.gate.alternatives.map label)), ("overrides", toJson r.takesPriority)]
def exportClause (c : Clause) : Json := Json.mkObj [
  ("start", toJson c.start), ("locator", toJson c.locator), ("hash", toJson c.fingerprint),
  ("parents", toJson c.sources), ("needs", toJson c.needs), ("reason", toJson c.reason),
  ("rules", toJson (c.rules.map exportRule))]
def exportAgreement (a : Agreement) : Json := Json.mkObj [
  ("version", toJson a.version), ("operator", toJson a.operator), ("checked", toJson a.checked),
  ("parties", toJson (a.parties.map label)), ("clauses", toJson (a.clauses.map exportClause))]
"""

REACH = """open Lean
partial def localReach (env : Environment) (pending : List Name)
    (seen : Std.HashSet Name := {}) : Std.HashSet Name := Id.run do
  let n :: ns := pending | return seen
  if seen.contains n || !(`Lean4Terms).isPrefixOf n then return localReach env ns seen
  let some info := env.find? n | return localReach env ns seen
  let body := (info.value? true).map Expr.getUsedConstants |>.getD #[]
  let more := info.type.getUsedConstants ++ body
  return localReach env (more.toList ++ ns) (seen.insert n)
def traceClaim (env : Environment) (name : Name) (allLocal := false) : Json :=
  let reach := localReach env [name]
  let hits := reach.toList.filter fun n ↦ allLocal || (`Lean4Terms.Corporations).isPrefixOf n
  toJson (name.toString, hits.map (·.toString))
"""


def invoke(args, stdin="", folder=None, name="run", log=None):
    result = subprocess.run(args, input=stdin.encode(), capture_output=True, cwd=ROOT)
    raw = result.stdout + result.stderr
    if folder is not None:
        (folder / (name + ".log")).write_bytes(raw)
        log[name] = dict(argv=args, stdin_sha256=digest(stdin.encode()), exit_code=result.returncode,
                         output_sha256=digest(raw))
    require(result.returncode == 0, name + " failed: " + raw.decode(errors="replace")[-1500:])
    return result.stdout.decode()


def reconcile(key, doc, record):
    outline, notes, spans, _ = record
    require(doc["version"] == outline["version"] and doc["checked"] is True and
            doc["operator"] and doc["parties"], key + " identity or witness")
    rows = [r for r in outline["rows"] if r[2] not in inventory.LAYOUT]
    require(len(rows) == len(doc["clauses"]), key + " missing or additional unit")
    ids = {i for i, *_ in rows}
    counts = Counter()
    ns = namespace(key)
    declarations = {}
    for module, body in studies.sources(ns + ".Agreement").items():
        if module.startswith(ns + "."):
            for name, pos in re.findall(r"^def (\w+) : Clause :=\s+clause (\d+) ", body, re.M):
                require(int(pos) not in declarations, key + " duplicate source declaration")
                declarations[int(pos)] = (name, module)
    require(declarations.keys() == ids, key + " clause declaration coverage")
    for c, (i, j, _, _, _, h) in zip(doc["clauses"], rows, strict=True):
        read = notes[str(i)]
        require((i, h[:16]) == (c["start"], c["hash"]) and set(read[-1]) <= set(c["needs"])
                and all(p in ids and p < i for p in c["parents"]), key + " stale anchor " + str(i))
        require(bool(c["reason"]) != bool(c["rules"]), key + " empty unit " + str(i))
        unique = set()
        for r in c["rules"]:
            require((r["force"] == "priority") == bool(r["overrides"]) and
                    set(r["overrides"]) <= set(c["needs"]), key + " missing priority basis")
            sig = json.dumps(r, sort_keys=True)
            require(sig not in unique, key + " duplicate rule " + str(i))
            unique.add(sig)
            counts[r["force"]] += 1
        name, module = declarations[i]
        direct = [REGISTRY[key]["module"] + "." + p for p, deps in REGISTRY[key]["proofs"].items()
                  if name in deps]
        direct.extend(module + "." + p for module, claims in COMBINATIONS.items()
                      for p, deps in claims.items() if key + "." + name in deps)
        c.update(symbol=ns + "." + name, file=module_path(module).relative_to(ROOT).as_posix(),
                 targeted_properties=direct, end=j, sha256=h, topic=read[3], question=read[4], scope_hint=read[2],
                 selections=[rid for rid, lo, hi, _ in spans if lo < j and i < hi])
    by_loc = [(x["start"], x["locator"]) for x in inventory.entries(record, {})
              if x["kind"] not in inventory.LAYOUT]
    require([(c["start"], c["locator"]) for c in doc["clauses"]] == by_loc, key + " locator")
    return dict(units=len(rows), explanatory=sum(bool(c["reason"]) for c in doc["clauses"]),
                parameters=sum(len(c["needs"]) for c in doc["clauses"]),
                effects=sum(counts.values()), by_force=dict(counts),
                targeted_units=sum(bool(c["targeted_properties"]) for c in doc["clauses"]))


def extract(key, record, folder=None, log=None):
    ns = namespace(key)
    # No Analysis or umbrella module is imported by this process.
    source = f"import Lean\nimport {ns}.Agreement\n" + EXPORT
    source += f"#eval IO.println (exportAgreement {ns}.agreement).compress\n"
    raw = invoke(["lake", "env", "lean", "--stdin"], source, folder, "import-" + key, log)
    doc = json.loads(raw, object_pairs_hook=studies.unique)
    doc["summary"] = reconcile(key, doc, record)
    doc["module"] = ns + ".Agreement"
    doc["review"] = "draft"
    doc["summary_scope"] = "whole edition before filtering"
    doc["edition_checks"] = [p for p, deps in REGISTRY[key]["proofs"].items() if "agreement" in deps]
    return doc


def audit(folder, *, workers=1, selection=None):
    """Optionally audit a closed set of editions and combination modules."""
    structure()
    log = {}
    registry, combinations = REGISTRY, COMBINATIONS
    if selection is not None:
        keys, groups = map(set, selection)
        require(keys and keys <= REGISTRY.keys() and groups <= COMBINATIONS.keys(),
                "Unknown or empty research scope")
        registry = {k: v for k, v in REGISTRY.items() if k in keys}
        combinations = {k: v for k, v in COMBINATIONS.items() if k in groups}
        for module, claims in combinations.items():
            require(all(x.split(".")[0] in keys for deps in claims.values() for x in deps),
                    "Missing combination input " + module)
    modules = [r["module"] for r in registry.values()] + list(combinations)
    if selection is None:
        modules.insert(0, "Lean4Terms.Analysis")
    else:
        modules.extend(studies.MODELS[m]["module"] for r in registry.values() for m in r["adapters"])
    invoke(["lake", "build", *modules], folder=folder,
           name="agreement-build", log=log)
    records = inventory.load_all()
    documents, expected, prior = {}, {}, {}

    def read(key):
        calls = {}
        return extract(key, records[key], folder, calls), calls

    # Independent Lean imports share only the completed build. Merge in registry order.
    with ThreadPoolExecutor(max_workers=workers) as pool:
        imports = dict(zip(registry, pool.map(read, registry), strict=True))
    for key, item in registry.items():
        doc, calls = imports[key]
        log.update(calls)
        documents[key] = doc["summary"]
        (folder / ("agreement-" + key + ".json")).write_text(
            json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        ns = namespace(key) + "."
        for name, deps in item["proofs"].items():
            expected[item["module"] + "." + name] = {ns + d for d in deps}
        for model, deps in item["adapters"].items():
            prior[studies.MODELS[model]["module"] + ".witness"] = {ns + d for d in deps}

    combined = {}
    for module, claims in combinations.items():
        for prop, deps in claims.items():
            combined[module + "." + prop] = {
                namespace(k) + "." + d for k, d in (x.split(".") for x in deps)}
    expected.update(combined)
    source = "import Lean\n"
    source += "".join(f"import {m}\n" for m in modules) + REACH
    names = sorted({**expected, **prior})
    for name in names:
        require(re.fullmatch(r"Lean4Terms(\.\w+)+", name), name)
        source += f"#print axioms {name}\nrun_cmd logInfo (traceClaim (← getEnv) `{name}).compress\n"
    raw = invoke(["lake", "env", "lean", "--stdin"], source, folder, "agreement-audit", log)
    from .analyzers import audit as audit_axioms
    axioms = audit_axioms(raw, set(names))
    reach = studies.unique(json.loads(s) for s in raw.splitlines() if s.startswith("["))
    require(set(names) == reach.keys(), "Missing agreement dependency data")
    for name, deps in combined.items():
        linked = {sym for sym in reach[name] if re.search(r"\.(art\w+|paragraph_\d+)$", sym)}
        require(linked == deps, "Unmapped combined dependency " + name)
    for key, row in registry.items():
        ns = namespace(key) + "."
        for prop, direct in row["proofs"].items():
            if "agreement" in direct:
                continue
            name = row["module"] + "." + prop
            linked = {sym for sym in reach[name] if sym.startswith((ns + "art", ns + "paragraph_"))}
            require(linked == {ns + d for d in direct if d.startswith(("art", "paragraph_"))},
                    "Unmapped clause dependency " + name)
    for name, deps in {**expected, **prior}.items():
        require(deps and deps <= set(reach[name]), name + " disconnected: " + str(deps - set(reach[name])))
    return dict(documents=documents, proofs=len(expected), migrated_witnesses=len(prior),
                axioms=axioms, reachable=reach, runs=log)


def inspect(reference, locator=None, force=None):
    def label(k):
        _, _, _, product, _, name, _ = namespace(k).split(".")
        return product + "/" + name

    matches = [k for k in REGISTRY if reference in
               (k, label(k).split("/")[0], label(k), namespace(k), studies.SOURCES[k])]
    require(len(matches) == 1, "Choose " + ", ".join(f"{k} ({label(k)})" for k in matches or REGISTRY))
    key, = matches
    invoke(["lake", "build", namespace(key) + ".Agreement"])
    doc = extract(key, inventory.load_all()[key])
    if locator:
        doc["clauses"] = [c for c in doc["clauses"] if c["locator"] == locator or
                          "@" + str(c["start"]) == locator or
                          c["locator"].startswith((locator + ".", locator + "(", locator + "@"))]
        require(doc["clauses"], "Unknown locator " + locator)
    if force:
        require(force in doc["summary"]["by_force"], "Unknown force " + force)
        for c in doc["clauses"]:
            c["rules"] = [r for r in c["rules"] if r["force"] == force]
        doc["clauses"] = [c for c in doc["clauses"] if c["rules"]]
    if not locator and not force:
        doc["external"] = [[c["locator"], c["needs"]] for c in doc["clauses"] if c["needs"]]
        del doc["clauses"]
    return doc
