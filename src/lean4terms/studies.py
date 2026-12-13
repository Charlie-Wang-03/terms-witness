"""Protocol and proof graph. No dependency on a site, translation or editorial ID."""
import json
import re

from . import china
from .corpus import ROOT, load_versions, rule_source

HERE = ROOT / "research/studies"


def unique(items):
    result = {}
    for key, value in items:
        if key in result:
            raise ValueError("Duplicate key " + key)
        result[key] = value
    return result


def load(path):
    return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=unique)


def edition(v):
    for field, kind in (("effective_on", "Effective"), ("last_updated_on", "Updated"),
                        ("observed_at", "Observed")):
        if v.get(field):
            return kind + v[field][:10].replace("-", "") + "H" + v["id"].split("-")[-1][:8]
    raise ValueError("Undated source " + v["id"])


def corpus():
    catalog = load(HERE / "catalog.json")
    versions = unique((v["id"], v) for v in load_versions() + china.load()["source_versions"])
    sources, norms, extra = {}, {}, []
    for path, row in catalog.items():
        if not re.fullmatch(r"[A-Z]\w*/[A-Z]\w*/[A-Z]{2}/[A-Z]\w*/\w+", path):
            raise ValueError("Invalid document path " + path)
        folder = ROOT / "corpus" / path
        key, vid = row["alias"], row["version_id"]
        if key in sources or vid in sources.values():
            raise ValueError("Duplicate document " + path)
        sources[key] = vid
        if vid not in versions:
            versions[vid] = load(folder / "source.json")
            extra.append(versions[vid])
        v = versions[vid]
        if (vid != v["id"] or path.split("/")[2] != v["country_version"]
                or path.split("/")[-1] != edition(v)):
            raise ValueError("Version mismatch " + path)
        for r in load(folder / "norms.json"):
            clause = re.sub(r"[^\w]+", "-", r["article"]).strip("-") + "-" + r["span_sha256"][:10]
            if clause != r.pop("clause") or rule_source(r["id"]) != key:
                raise ValueError("Clause mismatch " + r["id"])
            ref = f"{path}/{clause}/{r['id']}"
            if ref in norms:
                raise ValueError("Duplicate norm " + ref)
            norms[ref] = r
    if set(versions) != set(sources.values()):
        raise ValueError("Source catalog coverage")
    paths = {p.parent.relative_to(ROOT / "corpus").as_posix()
             for p in (ROOT / "corpus").rglob("norms.json")}
    if paths != catalog.keys():
        raise ValueError("Unregistered or missing norm file")
    return catalog, sources, norms, extra


CATALOG, SOURCES, NORMS, EXTRA = corpus()
RULES = unique((r["id"], r) for r in NORMS.values())
DATA = dict(version_ids=SOURCES, rules=list(RULES.values()))
INTERPRETATIONS = load(HERE / "interpretations.json")
MODELS = load(HERE / "models.json")
ANALYSES = load(HERE / "analyses.json")
ANALYZERS = load(HERE / "analyzers.json")
RULEBOOKS = ANALYZERS["rulebooks"]
PROPERTIES = ANALYZERS["properties"]


def analysis_module(key):
    return "Lean4Terms.Analysis." + key.replace("/", ".")


def module_path(module):
    if not re.fullmatch(r"Lean4Terms(?:\.[A-Za-z]\w*)+", module):
        raise ValueError("Invalid module " + module)
    return ROOT / (module.replace(".", "/") + ".lean")


def sources(module):
    """Transitive local imports, dependencies first. Read complete files for review."""
    files = {}

    def visit(name):
        if name in files:
            return
        text = module_path(name).read_text(encoding="utf-8")
        files[name] = None
        for child in re.findall(r"^import (Lean4Terms\.[\w.]+)$", text, re.M):
            visit(child)
        del files[name]
        files[name] = text

    visit(module)
    return files


def model_text(key):
    return "\n".join(sources(MODELS[key]["module"]).values())


def references(analysis):
    keys = list(analysis["interpretations"])
    for model in analysis["models"]:
        keys.extend(MODELS[model]["interpretations"])
    return list(dict.fromkeys(n for k in keys for n in INTERPRETATIONS[k]["norms"]))


def lookup(term):
    """Resolve an exact path prefix, version ID, document alias or norm."""
    docs = {p for p, info in CATALOG.items()
            if term in (info["alias"], info["version_id"]) or (p + "/").startswith(term + "/")}
    refs = {n for n, r in NORMS.items() if n.rsplit("/", 2)[0] in docs
            or term in (n, r["id"], n.rsplit("/", 1)[0])}
    if not refs:
        raise ValueError("Unknown document or norm " + term)
    readings = {k for k, v in INTERPRETATIONS.items() if refs.intersection(v["norms"])}
    models = {k: v for k, v in MODELS.items() if readings.intersection(v["interpretations"])}
    # Keep separate evidence classes for the original registry and the CN case studies.
    versions = {CATALOG[path]["version_id"] for path in docs}
    clauses = {v["id"] for p in (ROOT / "data/clauses").glob("*.json")
               if (v := load(p))["agreement_version_id"] in versions}
    formal = [v for p in (ROOT / "data/findings").glob("*.json")
              if clauses.intersection((v := load(p))["clause_ids"])]
    proofs = load(ROOT / "proofs/registry.json")["declarations"]
    original = {f["id"]: [p["name"] for p in proofs if p["model_id"] == f["model_id"]]
                for f in formal}
    cases = {c["id"]: china.MODULES[c["lean_module"]] for c in china.load()["cases"]
             if c["source_version_id"] in versions}
    return dict(versions=sorted({CATALOG[n.rsplit("/", 2)[0]]["version_id"] for n in refs}),
                registry=original, china_cases=cases,
                rulebooks=[analysis_module(k) for k, ids in RULEBOOKS.items() if readings.intersection(ids)],
                norms=sorted(refs), interpretations=sorted(readings),
                modules={k: v["module"] for k, v in models.items()},
                declarations=[m["module"] + "." + t for m in models.values() for t in m["theorems"]],
                analyses=[k for k, a in ANALYSES.items() if refs.intersection(references(a))])


def require(valid, message):
    if not valid:
        raise ValueError(message)


def check_graph():
    """Audit both directions, including models without findings or publication."""
    for key, item in INTERPRETATIONS.items():
        require(item["reading"].strip() and item["norms"] and set(item["norms"]) <= NORMS.keys(),
                "Invalid interpretation " + key)
    for key, result in ANALYSES.items():
        require(result["assessment"].strip() and result["follow_up"].strip()
                and result["interpretations"] and set(result["interpretations"]) <= INTERPRETATIONS.keys()
                and set(result["models"]) <= MODELS.keys(), "Invalid analysis " + key)
        linked = {ref for m in result["models"] for ref in MODELS[m]["interpretations"]}
        require(not linked or set(result["interpretations"]) <= linked, "Unrelated model " + key)

    imports = set(module_path("Lean4Terms.Analysis").read_text(encoding="utf-8").splitlines())
    modules = [v["module"] for v in MODELS.values()]
    modules.extend(analysis_module(k) for k in [*PROPERTIES, *RULEBOOKS])
    require(PROPERTIES and RULEBOOKS and imports == {"import " + m for m in modules}
            and len(imports) == len(modules),
            "Analysis imports differ from registry")
    claims = set()
    for key, ids in RULEBOOKS.items():
        module = analysis_module(key)
        require(ids and len(ids) == len(set(ids)) and set(ids) <= INTERPRETATIONS.keys()
                and re.fullmatch(r"[A-Z]\w*(/[A-Z]\w*)*/Rulebook", key)
                and "namespace " + module + "\n" in module_path(module).read_text(encoding="utf-8"),
                "Invalid rulebook " + key)
        docs = {n.rsplit("/", 2)[0] for ident in ids for n in INTERPRETATIONS[ident]["norms"]}
        for name in sources(module):
            if name.startswith("Lean4Terms.Corporations."):
                require("/".join(name.split(".")[2:-1]) in docs, "Unmapped rulebook document " + name)
    for key, expected in PROPERTIES.items():
        module = analysis_module(key)
        files = sources(module)
        body = files[module]
        names = re.findall(r"^theorem (\w+)", body, re.M)
        require(names and "witness" in names and names == expected and len(names) == len(set(names))
                and body.count("namespace " + module + "\n") == 1
                and all(n == module or n.startswith(("Lean4Terms.Domains.", "Lean4Terms.Foundations."))
                        for n in files), "Invalid generic property " + key)
        claims.update(module + "." + n for n in names)
    for key, model in MODELS.items():
        module, ids = model["module"], model["interpretations"]
        require(module == "Lean4Terms.Analysis." + key.replace("/", ".")
                and ids and set(ids) <= INTERPRETATIONS.keys(), "Invalid model " + key)
        files = sources(module)
        body = files[module]
        docs = {n.rsplit("/", 2)[0] for ident in ids for n in INTERPRETATIONS[ident]["norms"]}
        for name in files:
            if name.startswith("Lean4Terms.Corporations."):
                require("/".join(name.split(".")[2:-1]) in docs, "Unmapped document " + name)
        names = re.findall(r"^theorem (\w+)", body, re.M)
        require(names and len(names) == len(set(names)) == len(model["theorems"])
                and set(names) == set(model["theorems"]) and "witness" in names
                and set(model.get("rewrite_checks", [])) <= set(names) - {"witness"}
                and body.count("namespace " + module + "\n") == 1,
                "Unmapped theorem " + module)
        claims.update(module + "." + n for n in names)

    # Independent US and China registries audit their own theorem files.
    formal = load(ROOT / "proofs/registry.json")["declarations"]
    audited = {row["file"] for row in formal} | set(china.MODULES.values())
    audited.update(module_path(v["module"]).relative_to(ROOT).as_posix() for v in MODELS.values())
    audited.update(module_path(analysis_module(k)).relative_to(ROOT).as_posix() for k in PROPERTIES)
    from . import agreements, probes, semantics
    audited.update(agreements.structure())
    audited.update(semantics.structure())
    audited.update(probes.structure())
    tree = {p.relative_to(ROOT).as_posix() for p in (ROOT / "Lean4Terms").rglob("*.lean")}
    imported = set()
    for line in (ROOT / "Lean4Terms.lean").read_text(encoding="utf-8").splitlines():
        if line.startswith("import Lean4Terms."):
            imported.update(module_path(m).relative_to(ROOT).as_posix() for m in sources(line[7:]))
    for v in load(ROOT / "models/registry.json")["models"]:
        folder = "/".join(v["lean_module"].split(".")[2:-1])
        require(CATALOG[folder]["version_id"] == v["source_version_id"], "Registry model version")
    for case in china.load()["cases"]:
        folder = "/".join(china.MODULES[case["lean_module"]].split("/")[2:-1])
        require(CATALOG[folder]["version_id"] == case["source_version_id"], "Case module version")
    require(tree == imported | {"Lean4Terms/AxiomAudit.lean"} and audited <= tree, "Orphan Lean file")
    for path in tree | {"Lean4Terms.lean"}:
        text = (ROOT / path).read_text(encoding="utf-8")
        require(not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|extern)\b", text), path)
        if re.search(r"\b(theorem|lemma)\b", text):
            require(path in audited and len(re.findall(r"\b(theorem|lemma)\b", text))
                    == len(re.findall(r"^theorem \w+", text, re.M)), "Unaudited theorem " + path)
    return claims
