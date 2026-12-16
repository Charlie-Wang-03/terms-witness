"""Company handoff and website evidence index, derived from the same public records."""
import argparse
from collections import defaultdict
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT), str(ROOT / "src")]
from lean4terms import agreements, inventory, studies
from lean4terms.studies import load, require
from research.studies import origins
from scripts import trace_reports


def build(graph):
    editions = inventory.editions()
    origins.verify({v["id"]: v for _, v in editions.values()})
    associations = inventory.associations()
    spans = inventory.evidence(editions)
    original = defaultdict(set)
    for declaration in load(ROOT / "proofs/registry.json")["declarations"]:
        original[declaration["source_version_id"]].add(declaration["file"])
    rows = {}
    for path, item in studies.CATALOG.items():
        company, product, region, document, edition = path.split("/")
        alias = item["alias"]
        folder, source = editions[alias]
        require(folder == path and source["id"] == item["version_id"], path)
        # A model can draw on several editions. Record a reference, not proof of each clause.
        related = set(original[source["id"]])
        for rid, *_ in spans[alias]:
            entry = associations.get(rid, {})
            related.update(entry.get("china_files", []))
            related.update(m.replace(".", "/") + ".lean" for m in entry.get("modules", []))
        require(all((ROOT / file).is_file() for file in related), path + " study module")
        rows[alias] = dict(company=company, product=product, region=region, document=document,
                           edition=edition, path=path, source=source, model=None, modules={},
                           linked={}, sections={}, related=sorted(related))
        model = agreements.REGISTRY.get(alias)
        if model:
            rows[alias]["model"] = "Lean4Terms/Corporations/" + path + "/Agreement.lean"
            rows[alias]["modules"][model["module"]] = list(model["proofs"])
    for module, claims in agreements.COMBINATIONS.items():
        for name, refs in claims.items():
            for alias in sorted({ref.split(".")[0] for ref in refs}):
                rows[alias]["modules"].setdefault(module, []).append(name)
    for name, proof in graph["proofs"].items():
        for e in proof["evidence"]:
            if e["basis"] == "case":  # A court extract is not a catalog edition.
                continue
            row = rows[graph["spans"][e["span"]]["alias"]]
            row["linked"][name] = proof["module"]
    for fid, point in graph["findings"].items():
        for span in point["spans"]:
            if "kind" in graph["spans"][span]:
                continue
            rows[graph["spans"][span]["alias"]]["sections"][fid] = point
    companies = defaultdict(list)
    for row in sorted(rows.values(), key=lambda r: r["path"]):
        folder = ROOT / "corpus" / row["path"]
        require(all((folder / file).is_file() for file in ("outline.json", "norms.json")), row["path"])
        if row["model"]:
            require((ROOT / row["model"]).is_file(), row["model"])
        for module in row["modules"]:
            require(studies.module_path(module).is_file(), module)
        companies[row["company"]].append(row)
    return dict(companies)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("company", nargs="?", help="Catalog company key, e.g. Alibaba")
    args = parser.parse_args()
    books = trace_reports.catalog(load(ROOT / "web/journal.json"))
    companies = build(trace_reports.resolve(books))
    trials = defaultdict(list)
    for batch in ("holdout", "transfer"):
        for path in load(ROOT / "research" / batch / "sources.json"):
            trials[path.split("/")[0]].append(f"research/{batch}/{path}.rules")
    keys = sorted(companies.keys() | trials.keys())
    if args.company and args.company not in keys:
        parser.error("No catalog or trial entry. See docs/new-company.md. Known keys: " + ", ".join(keys))
    for key in [args.company] if args.company else keys:
        rows = companies.get(key, [])
        print(key, "catalog", len(rows), "independent", sum(bool(r["model"]) for r in rows),
              "frozen trials", len(trials[key]))
        if args.company:
            for path in trials[key]:
                print("  Frozen trial:", path)
            for r in rows:
                print("  corpus/" + r["path"], r["source"]["id"])
                print("    model:", r["model"] or "no independent agreement")
                for file in r["related"]:
                    print("    selected study:", file)
                for module in r["modules"]:
                    print("    proof:", module.replace(".", "/") + ".lean")
                for fid in r["sections"]:
                    print("    report:", fid)
    print("Registered evidence only. Check original scope, proofs and unmapped work separately.")


if __name__ == "__main__":
    main()
