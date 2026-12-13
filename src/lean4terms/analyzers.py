"""Export actual Lean rulebooks, search in Python and replay with kernel proofs."""
from collections import Counter
from datetime import datetime, timezone
import json
from pathlib import Path
import re
import subprocess
import sys

from . import studies
from .corpus import ROOT, digest
from .finite import solve
from .studies import analysis_module, require

IMPORT = "import Lean4Terms.Analysis\n"
TABLES = ("introSteps", "positions", "duties", "edges", "goals", "grants", "demands")


def encode(obj):
    return json.dumps(obj, sort_keys=True, ensure_ascii=False, separators=(",", ":"))


def validate(key, sample):
    refs = sample["readings"]
    require(re.fullmatch("[A-Za-z][A-Za-z0-9]*", sample["name"]) and sample["assumptions"].strip()
            and refs and set(refs) <= set(studies.RULEBOOKS[key]), "Unmapped sample " + key)
    norms = {n.rsplit("/", 1)[1]: n for r in refs for n in studies.INTERPRETATIONS[r]["norms"]}
    for event, norm in sample["program"]:
        require(event.strip() and norm in norms, "Missing event norm " + event)
    for field in TABLES:
        for row in sample[field]:
            require(row["norm"] in norms, "Missing norm " + row["norm"])
            require(all(v.strip() for v in row.values() if isinstance(v, str)), "Empty binding")
    require(sample["introSteps"], "Missing initial state")
    if sample["duties"]:
        require(len(sample["duties"]) >= 2 and sample["domain"]
                and len(set(sample["domain"])) == len(sample["domain"]), "Empty or ambiguous plan domain")
    return dict(sorted(norms.items()))


def declaration(module, i, name, certificate):
    """Render only indices, internal status tags and validated names, never source text."""
    rows, extra = [], []
    for row in certificate["results"]:
        values = row.get("indices", row.get("plans", []))
        rows.append(f'("{row["status"]}", {values})')
        if "core" in row:
            pairs = [(j, row["without"][str(j)]) for j in row["core"]]
            extra.append(f"({module}.samples[{i}]?).map (fun s => minimal s {pairs}) = some true")
    goal = (f'({module}.samples[{i}]?).bind (fun s => analyze s {certificate["trees"]})'
            f' = some [{", ".join(rows)}]')
    return f"theorem {name} : " + " ∧ ".join([goal, *extra]) + f" := by decide\n#print axioms {name}\n"


def audit(stdout, names):
    deps = studies.unique((n, [a.strip() for a in items.split(",")] if items else [])
                          for n, items in re.findall(
                              r"'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^]]*)\])",
                              stdout))
    require(names and names == deps.keys(), "Incomplete certificate audit")
    for n, axioms in deps.items():
        require(set(axioms) <= {"propext", "Classical.choice", "Quot.sound"}, "Dependency " + n)
    return deps


def projections(invoke):
    studies.check_graph()
    books = studies.RULEBOOKS
    invoke("build", ["lake", "build", "Lean4Terms.Analysis"])
    cmd = ["lake", "env", "lean", "--stdin"]
    source = IMPORT + "".join(f"#eval IO.println (Lean.toJson {analysis_module(k)}.samples).compress\n"
                              for k in books)
    lines = invoke("export", cmd, source).splitlines()
    return {key: json.loads(line, object_pairs_hook=studies.unique)
            for key, line in zip(books, lines, strict=True)}


def batch(invoke):
    inputs = projections(invoke)
    records, dependencies = {}, {}
    names = {analysis_module(k) + "." + n for k, ns in studies.PROPERTIES.items() for n in ns}
    proof = IMPORT + "open Lean4Terms.Analysis.Finite\n"
    proof += "".join("#print axioms " + n + "\n" for n in sorted(names))
    for key, ids in studies.RULEBOOKS.items():
        module = analysis_module(key)
        readings = set()
        for i, sample in enumerate(inputs[key]):
            deps = validate(key, sample)
            dependencies.update(deps)
            readings.update(sample["readings"])
            ident = key + "/" + sample["name"]
            name = module + ".checked_" + sample["name"]
            require(name not in names, "Duplicate sample " + ident)
            names.add(name)
            answer = solve(sample)
            proof += declaration(module, i, name, answer)
            records[ident] = dict(sample=sample, certificate=answer, theorem=name)
        require(readings == set(ids), "Unused readings in " + key)
    deps = audit(invoke("certificates", ["lake", "env", "lean", "--stdin"], proof), names)
    sources = {p: studies.CATALOG[p]["version_id"] for p in
               sorted({n.rsplit("/", 2)[0] for n in dependencies.values()})}
    readings = {k: [n.rsplit("/", 1)[1] for n in studies.INTERPRETATIONS[k]["norms"]]
                for ids in studies.RULEBOOKS.values() for k in ids}
    return dict(readings=readings, scope="finite rulebook projections, conditional on listed assumptions",
                review="draft", versions=sources, norms=dependencies, samples=records, axioms=deps)


def check_replay(path, output):
    require(encode(studies.load(Path(path))) == encode(output), "Replay differs from current rulebooks")


def run(check=False, replay=None):
    start = datetime.now(timezone.utc)
    folder = ROOT / "artifacts/runs" / ("analyze-" + start.strftime("%Y%m%dT%H%M%S%fZ"))
    folder.mkdir(parents=True)
    log = dict(started_at=start.isoformat(), cwd=".", python=sys.version, argv=sys.argv,
               commands=[], exit_code=1)

    def invoke(label, cmd, source=None):
        if source:
            (folder / (label + ".lean")).write_bytes(source.encode())
        proc = subprocess.run(cmd, cwd=ROOT, input=source.encode() if source else None, capture_output=True)
        (folder / (label + ".log")).write_bytes(proc.stdout + proc.stderr)
        log["commands"].append(dict(argv=cmd, exit_code=proc.returncode,
                                    input_sha256=digest((source or "").encode()),
                                    output_sha256=digest(proc.stdout + proc.stderr)))
        require(proc.returncode == 0, "Failed " + label + ", see " + str(folder))
        return proc.stdout.decode()

    try:
        log["lean"] = invoke("version", ["lake", "env", "lean", "--version"]).strip()
        paths = [Path(__file__).resolve(), ROOT / "src/lean4terms/finite.py", ROOT / "src/lean4terms/studies.py",
                 ROOT / "lean-toolchain", *(studies.HERE.glob("*.json")), *(ROOT / "corpus").rglob("norms.json"),
                 *(ROOT / "Lean4Terms").rglob("*.lean")]
        log["inputs"] = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes()) for p in sorted(paths)}
        output = batch(invoke)
        output["inputs_sha256"] = digest(encode(log["inputs"]).encode())
        if replay:
            check_replay(replay, output)
        payload = (encode(output) + "\n").encode()
        (folder / "results.json").write_bytes(payload)
        log["results_sha256"] = digest(payload)
        def counts(control):
            rows = Counter((r["family"], r["status"]) for s in output["samples"].values()
                           if s["sample"]["controlOnly"] == control for r in s["certificate"]["results"])
            return {f"{k}/{v}": n for (k, v), n in sorted(rows.items())}

        summary = dict(samples=len(output["samples"]), results=counts(False), controls=counts(True),
                       folder=folder.relative_to(ROOT).as_posix(), replayed=bool(replay))
        log.update(summary=summary, exit_code=0)
        return summary if check or replay else output
    finally:
        log["finished_at"] = datetime.now(timezone.utc).isoformat()
        (folder / "execution.json").write_bytes((json.dumps(log, indent=2) + "\n").encode())
