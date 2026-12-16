"""Check the published article evidence and run Lean without private captures."""
from datetime import datetime, timezone
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT), str(ROOT / "src")]
from lean4terms import agreements, analyzers, inventory, studies
from lean4terms.studies import require
from research.repair import verify
from research.articles.case_evidence import anchors


def check(selected=None, folder=None):
    sources = inventory.editions()
    manifests = sorted(Path(__file__).parent.glob("*/evidence.json"))
    if selected is not None:
        manifests = [p for p in manifests if p.parent.name in selected]
        require(manifests and {p.parent.name for p in manifests} == set(selected),
                "Unknown or empty article selection")
    declarations, imports, names = [], set(), set()
    needs_repair = selected is None
    for manifest in manifests:
        package = studies.load(manifest)
        bindings = set(anchors(package, manifest.parent.name))
        for key, document in package["sources"].items():
            path, version = sources[key]
            require(document["version"] == version["id"] and
                    all(version[k] == v for k, v in document.items() if k not in ("version", "spans", "context")), key)
            outline = studies.load(ROOT / "corpus" / path / "outline.json")
            by_start = {f"{key}@{r[0]}": r[-1] for r in outline["rows"]}
            for start, row in document.get("context", {}).items():
                require(by_start[f"{key}@{start}"] == row["sha256"], key + start)
            for ref, digest in document["spans"].items():
                expected = by_start.get(ref) if "@" in ref else studies.RULES[ref]["span_sha256"]
                require(ref.startswith(key) and digest == expected, ref)
                bindings.add(ref)
        proof, = manifest.parent.glob("*.lean")
        text = proof.read_text(encoding="utf8")
        require(not re.search(r"\b(sorry|admit|axiom|native_decide)\b", text), "Proof escape")
        namespace, = re.findall(r"^namespace (\S+)", text, re.M)
        declared = {namespace+"."+n for n in re.findall(r"^theorem (\w+)", text, re.M)}
        require(declared and declared == package["theorems"].keys() and not names.intersection(declared)
                and all(set(refs) <= bindings for refs in package["theorems"].values()), proof.name)
        names.update(declared)
        imports.update(re.findall(r"^import (Lean4Terms\.\S+)", text, re.M))
        needs_repair |= bool(re.search(r"^import research\.repair\.", text, re.M))
        declarations.append(text[text.index("\nnamespace "):])
    require(names, "No article theorems")
    modules, program, existing = [], "", {}
    if needs_repair:
        modules, program, existing = verify.bundle(studies.load(ROOT/"research/repair/sources.json"), {"inputs": {}})
    if folder is None:
        folder = ROOT/"artifacts/runs"/datetime.now(timezone.utc).strftime("articles-%Y%m%dT%H%M%S%fZ")
    folder.mkdir(parents=True)
    calls = {}
    targets = sorted(set(modules) | imports)
    if targets:  # An empty target list would build the entire default project.
        agreements.invoke(["lake", "build", *targets], folder=folder, name="build", log=calls)
    source = "\n".join(["import Std", *("import "+m for m in sorted(imports)), program, *declarations,
                        *("#print axioms "+n for n in sorted(names))]) + "\n"
    out = agreements.invoke(["lake", "env", "lean", "--stdin"], source, folder, "audit", calls)
    axioms = analyzers.audit(out, names | set(existing))
    print(folder.name, len(names), "article proofs checked")
    return dict(proofs=sorted(names), axioms=axioms, runs=calls)


if __name__ == "__main__":
    check()
