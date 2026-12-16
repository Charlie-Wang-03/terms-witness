"""Resolve report sections against existing evidence and proof registries. No network or private cache."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT), str(ROOT / "src")]
from lean4terms import agreements, inventory, studies
from lean4terms.studies import load, require
from research.articles.case_evidence import anchors

FORMS = {"overview": ("企业综合报告", "Company review"), "focus": ("企业专项报告", "Focused company study"),
         "topic": ("专题报告", "Comparative study"), "index": ("证据索引", "Evidence index")}
KEY = r"[a-z]+(?:-[a-z]+)*"


def text(path):
    return (ROOT / path).read_text(encoding="utf8")


def catalog(settings):
    items = {}
    for path in sorted((ROOT / "research/reports").glob("*.json")):
        item = load(path)
        require(item["form"] in ("overview", "focus", "topic") and item["findings"], path.name)
        require("id" not in item, "Use filename as report id")
        items[path.stem] = dict(id=path.stem, **item)
    companies = {path.split("/")[0] for path in studies.CATALOG}
    for index in settings["indexes"]:
        require(index["form"] == "index" and index["id"] not in items and
                index["group"] in companies and "findings" not in index, "Evidence index")
        items[index["id"]] = index.copy()
    for key, r in items.items():
        require(re.fullmatch(KEY, key) and re.fullmatch(
            r"research/(inventory/[\w-]+|articles/[\w-]+/report)\.md", r["file"]), key)
        require(r["group"] in settings["groups"] and all(r[f].strip() for f in
                ("label", "service", "claim", "title", "summary", "review", "keywords")), key)
        r["kind"], r["type"] = FORMS[r["form"]]
        body = text(r["file"])
        require(body.startswith("# "), key)
        r["name"], r["text"] = body[2:].split("\n", 1)
        r["path"] = "studies/" + key + ".html"
    require(len({r["file"] for r in items.values()}) == len(items), "Duplicate manuscript")
    return items


def sources(path, files):
    """Conservative file dependencies for review, distinct from theorem dependencies."""
    if path in files:
        return
    content = text(path)
    files[path] = hashlib.sha256(content.encode()).hexdigest()
    for module in re.findall(r"^import ((?:Lean4Terms|research)(?:\.\w+)+)$", content, re.M):
        sources(module.replace(".", "/") + ".lean", files)


class Resolver:
    def __init__(self):
        self.editions = inventory.editions()
        self.proofs = {}
        self.outlines = {}
        self.clauses = {}
        self.spans = {}
        self.case_refs = {}
        self.files = {}

        def add(name, module, registry, refs):
            require(name not in self.proofs, name)
            self.proofs[name] = module, registry, refs

        for alias, item in agreements.REGISTRY.items():
            module = item["module"]
            for short, units in item["proofs"].items():
                add(module+"."+short, module.replace(".", "/")+".lean", "research/inventory/agreements.json",
                    [(alias, x, None) for x in units])
        for module, claims in agreements.COMBINATIONS.items():
            for short, units in claims.items():
                add(module+"."+short, module.replace(".", "/")+".lean", "research/inventory/combinations.json",
                    [(*x.split(".", 1), None) for x in units])
        for path in sorted((ROOT/"research/articles").glob("*/evidence.json")):
            evidence = load(path)
            module, = path.parent.glob("*.lean")
            bindings = {}
            for ref, record in anchors(evidence, path.parent.relative_to(ROOT).as_posix()).items():
                require(ref not in self.case_refs and record["alias"] not in self.editions, ref)
                self.case_refs[ref] = record
                bindings[ref] = record["alias"], ref, record["sha256"]
            for alias, doc in evidence["sources"].items():
                require(self.editions[alias][1]["id"] == doc["version"], alias)
                for ref, digest in doc["spans"].items():
                    require(ref not in bindings, ref)
                    bindings[ref] = alias, ref, digest
            for name, refs in evidence["theorems"].items():
                add(name, module.relative_to(ROOT).as_posix(), path.relative_to(ROOT).as_posix(),
                    [bindings[x] for x in refs])

    def span(self, alias, unit, digest):
        if unit in self.case_refs:
            self.spans[unit] = self.case_refs[unit]
            return dict(span=unit, unit=unit, translation=None)
        directory, edition = self.editions[alias]
        folder = "corpus/" + directory
        if alias not in self.outlines:
            outline = load(ROOT/folder/"outline.json")
            require(outline["version"] == edition["id"] and
                    outline["text_sha256"] == edition["normalized_sha256"], alias)
            self.outlines[alias] = studies.unique((row[0], row) for row in outline["rows"])
        rows = self.outlines[alias]
        translation = None
        if digest is None:
            if alias not in self.clauses:
                table = {}
                ns = agreements.namespace(alias)
                for mod, body in studies.sources(ns+".Agreement").items():
                    if not mod.startswith(ns+"."):
                        continue
                    for name, pos, locator, code in re.findall(
                            r'^def (\w+) : Clause :=\s+clause (\d+) "([^"]*)" "([a-f0-9]{16})"', body, re.M):
                        require(name not in table, mod+"."+name)
                        table[name] = int(pos), code, locator, mod.replace(".", "/")+".lean"
                self.clauses[alias] = table
            require(unit in self.clauses[alias], alias+"."+unit)
            start, code, locator, translation = self.clauses[alias][unit]
            require(rows[start][-1][:16] == code, unit)
        elif "@" in unit:
            owner, pos = unit.split("@")
            require(owner == alias, unit)
            start = int(pos)
        else:
            norms = load(ROOT/folder/"norms.json")
            norm, = [n for n in norms if n["id"] == unit]
            require(norm["span_sha256"] == digest, unit)
            start, end, label = norm["start"], norm["end"], norm["article"]
            translation = folder+"/norms.json"
        if digest is None or "@" in unit:
            _, end, _, label, _, actual = rows[start]
            require(digest is None or digest == actual, unit)
            if translation:
                label = locator
            digest = actual
        key = edition["id"]+"@"+str(start)+"-"+str(end)
        span = dict(version=edition["id"], alias=alias, folder=folder, start=start, end=end,
                    article=label, sha256=digest, raw_sha256=edition["raw_sha256"],
                    text_sha256=edition["normalized_sha256"])
        require(self.spans.setdefault(key, span)["sha256"] == digest, key)
        result = dict(span=key, unit=unit, translation=translation)
        if translation and translation.endswith("norms.json"):
            result["interpretations"] = [k for k,v in studies.INTERPRETATIONS.items()
                                         if any(n.startswith(directory+"/") and n.endswith("/"+unit)
                                                for n in v["norms"])]
        return result

    def proof(self, name):
        require(name in self.proofs, "Unregistered theorem "+name)
        module, registry, refs = self.proofs[name]
        short = name.split(".")[-1]
        require(re.search(r"^theorem "+re.escape(short)+r"\b", text(module), re.M), name)
        if module not in self.files:
            files = {}
            sources(module, files)
            self.files[module] = files
        anchors = [self.span(*ref) for ref in refs]
        for a in anchors:
            if a["translation"] and a["translation"].endswith(".lean"):
                require(a["translation"] in self.files[module], name+" missing import")
            if not a["translation"]:
                # In these studies interpretation and proof live in the same Lean module.
                a.update(translation=module, basis="case" if a["unit"] in self.case_refs else "article")
            else:
                a["basis"] = "norm" if a["translation"].endswith(".json") else "clause"
        return dict(module=module, registry=registry, evidence=anchors)


def resolve(books):
    db = Resolver()
    findings, proofs = {}, {}
    for key, r in books.items():
        headings = re.findall(r"^## (.+)", r["text"], re.M)
        companies, used = set(), set()
        for slug, point in r.get("findings", {}).items():
            fid = key+"/"+slug
            section, names = point["section"], point["proofs"]
            require(re.fullmatch(KEY, slug) and section not in used and headings.count(section) == 1, fid)
            require(names and len(names) == len(set(names)), fid)
            used.add(section)
            files, spans = {}, set()
            for name in names:
                if name not in proofs:
                    proofs[name] = db.proof(name)
                record = proofs[name]
                files.update(db.files[record["module"]])
                spans.update(e["span"] for e in record["evidence"])
            require(spans, fid+" lacks textual evidence")
            for s in spans:
                row = db.spans[s]
                if s in db.case_refs:
                    require(row["folder"] == "research/articles/"+key and
                            r["file"] == row["folder"]+"/report.md", fid)
                    companies.add(key)
                else:
                    companies.add(row["folder"].split("/")[1])
            findings[fid] = dict(report=r["file"], section=section, url="zh-CN/"+r["path"]+"#claim-"+slug,
                                 proofs=names, spans=sorted(spans), imports=sorted(files),
                                 seeAlso=point.get("seeAlso", []))
        if used:
            require(len(companies) > 1 if r["form"] == "topic" else companies == {r["group"]},
                    key+" company scope: "+str(sorted(companies)))
    for fid, record in findings.items():
        require(all(k in findings and k != fid for k in record["seeAlso"]), fid+" bad comparison")
    layers = {"Lean4Terms/Foundations": "kernel", "Lean4Terms/Domains": "semantics",
              "Lean4Terms/Corporations": "translation", "Lean4Terms/Analysis": "analysis"}
    imports = {}
    for files in db.files.values():
        for path, sha in files.items():
            layer = layers.get("/".join(path.split("/")[:2]), "study")
            imports[path] = dict(layer=layer, sha256=sha)
    return dict(findings=findings, proofs=proofs, spans=db.spans, imports=imports)


def affected(graph, target):
    """Match a precise edition, clause, theorem, file or report. No substring guesses."""
    for fid, item in graph["findings"].items():
        report = fid.split("/")[0]
        keys = {fid, report, item["report"], "research/reports/"+report+".json",
                *item["proofs"], *item["imports"], *item["spans"]}
        for name in item["proofs"]:
            proof = graph["proofs"][name]
            keys.add(proof["registry"])
            for ref in proof["evidence"]:
                span = graph["spans"][ref["span"]]
                keys.update([span["version"], span["alias"], span["alias"]+"@"+str(span["start"]),
                             span["alias"]+"."+ref["unit"], ref["unit"], ref["translation"]])
                for f in ("outline.json", "reading.json", "source.json", "norms.json"):
                    if (ROOT/span["folder"]/f).exists():
                        keys.add(span["folder"]+"/"+f)
                if ref.get("interpretations"):
                    keys.update(["research/studies/interpretations.json", *ref["interpretations"]])
        if target is None or target in keys:
            yield fid


def handoff(graph, selected):
    points = {k: graph["findings"][k] for k in selected}
    result = {"findings": points}
    for table in ("proofs", "spans", "imports"):
        result[table] = {k: graph[table][k] for p in points.values() for k in p[table]}
    # Other reports may discuss a related result without depending on its proof.
    result["related"] = sorted(k for k, p in graph["findings"].items()
                               if k not in points and set(p["seeAlso"]).intersection(points))
    inputs = {v["report"] for v in points.values()}
    inputs.update("research/reports/"+k.split("/")[0]+".json" for k in points)
    inputs.update(p["registry"] for p in result["proofs"].values())
    inputs.update({"research/studies/catalog.json", "lean-toolchain"})
    for span in result["spans"].values():
        inputs.update(span["folder"]+"/"+file for file in
                      ("source.json", "outline.json", "norms.json", "reading.json")
                      if (ROOT/span["folder"]/file).is_file())
    if any(e.get("interpretations") for p in result["proofs"].values() for e in p["evidence"]):
        inputs.add("research/studies/interpretations.json")
    result["inputs"] = {k: hashlib.sha256(text(k).encode()).hexdigest() for k in inputs}
    result["fingerprint"] = hashlib.sha256(json.dumps(result, sort_keys=True).encode()).hexdigest()
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--impact", help="Report, finding, edition, alias@offset, theorem or repository path")
    parser.add_argument("--json", action="store_true", help="Return the resolved graph for the selected scope")
    args = parser.parse_args()
    settings = load(ROOT/"web/journal.json")
    books = catalog(settings)
    graph = resolve(books)
    selected = list(affected(graph, args.impact))
    if not selected:
        parser.error("No selected findings matched. Unmapped changes require manual review.")
    result = handoff(graph, selected)
    if args.json:
        print(json.dumps(result, ensure_ascii=False, indent=2, sort_keys=True))
    else:
        for fid in selected:
            r = graph["findings"][fid]
            print(fid, r["section"], r["report"], sep="  ")
        if result["related"]:
            print("Related comparisons (no proof dependency):", ", ".join(result["related"]))
        print("Input fingerprint:", result["fingerprint"])
        print(len(selected), "sections in scope. Structural trace only. Run the proof checks separately.")


if __name__ == "__main__":
    main()
