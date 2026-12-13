"""Run the same isolated transport, baseline and typed engine on one sealed cohort."""
import argparse
from pathlib import Path
import sys

import binding
import certificates
import infer
from lean4terms import agreements, analyzers, studies
from lean4terms.corpus import ROOT, digest
from lean4terms.studies import require

HERE = Path(__file__).resolve().parent
OLD = HERE.parent / "holdout"
NEW = HERE.parent / "transfer"
sys.path.insert(0, str(OLD))
import model
import trial

READINGS = ("plain", "text", "aligned")


def engine():
    model.freeze()
    paths = [*HERE.glob("*.py"), HERE/"Evidence.lean", HERE/"calibration.json",
             *OLD.glob("*.py"), OLD/"lock.json", OLD/"first.json"]
    return {p.relative_to(ROOT).as_posix(): digest(p.read_bytes()) for p in sorted(paths)}


def check_seal():
    lock = studies.load(NEW/"engine.json")
    require(engine() == lock["engine"] and digest((NEW/"protocol.md").read_bytes())
            == lock["protocol"], "Changed engine or protocol")
    return lock


def get(root, key, part):
    return studies.load(root/f"{key}-{part}.json")


def execute(items, root, log, annotations, calibration):
    hashes = log["hashes"] = {}
    for key, (name, doc, slots) in items.items():
        baseline, mapping = trial.prepare(name, doc)
        packets, typed = {}, {}
        for view in READINGS:
            packets[view], typed[view] = binding.bind(baseline["primary"], mapping,
                                                     annotations[key], view)
        mapping["types"] = typed
        h = hashes[key] = {}
        h["input"] = trial.save(root/f"{key}-input.json", dict(baseline=baseline, views=packets))
        h["mapping"] = trial.save(root/f"{key}-mapping.json", mapping)

    # No reading of a previous result or of the decoding map until *all* outputs exist.
    for key in items:
        packet = get(root, key, "input")
        result = dict(baseline=trial.search(packet["baseline"]),
                      views={v: infer.evaluate(**packet["views"][v]) for v in READINGS})
        hashes[key]["result"] = trial.save(root/f"{key}-result.json", result)
    for key, (_, doc, slots) in items.items():
        packet, mapping, res = [get(root, key, k) for k in ("input", "mapping", "result")]
        if calibration:
            old = studies.load(OLD/"first.json")["hashes"][key]["result"]
            require(digest((analyzers.encode(res["baseline"])+"\n").encode()) == old, "Baseline drift")
        old = trial.audit(root, log, key, packet["baseline"], mapping, res["baseline"], doc, slots)
        cases = {}
        for view in READINGS:
            data, answer = packet["views"][view], res["views"][view]
            binding.replay(data, answer)
            cases[view] = (data, answer)
        module = (root/(doc["module"].replace(".", "/")+".lean")).read_text(encoding="utf-8")
        src, names, links = certificates.render(cases, mapping, slots, module)
        require(len(links) == sum(len(answer["queries"]) for _, answer in cases.values()),
                "Missing certificate")
        deps = {}
        if names:
            (root/f"{key}-typed.lean").write_bytes(src.encode())
            raw = agreements.invoke(["lake", "env", "lean", "--stdin"], src, root,
                                    key+"-typed", log["runs"])
            deps = analyzers.audit(raw, names)
        proofs = dict(baseline=old, claims=links, axioms=deps, certificate=digest(src.encode()))
        hashes[key]["proof"] = trial.save(root/f"{key}-proof.json", proofs)
        print(key, "verified")
    if not calibration and (NEW/"first.json").exists():
        require(hashes == studies.load(NEW/"first.json")["hashes"], "Transfer replay drift")


def run():
    parser = argparse.ArgumentParser()
    parser.add_argument("--calibrate", action="store_true")
    parser.add_argument("--inputs-only", action="store_true")
    args = parser.parse_args()
    start = trial.now()
    root = ROOT/"artifacts/runs"/("infer-"+start.strftime("%Y%m%dT%H%M%S%fZ"))
    root.mkdir(parents=True)
    print(root.relative_to(ROOT))
    log = dict(started_at=start.isoformat(), cwd=str(ROOT), argv=sys.argv, python=sys.version,
               exit_code=1, runs={})
    try:
        home = OLD if args.calibrate else NEW
        log["engine"] = engine() if args.calibrate else check_seal()["engine"]
        sources = studies.load(home/"sources.json")
        annotations = studies.load(HERE/"calibration.json" if args.calibrate else home/"annotations.json")
        require({d["cache"] for d in sources.values()} == set(annotations) and
                len(sources) == len(annotations) and sources, "Invalid sample")
        log["inputs"] = {p.relative_to(ROOT).as_posix(): digest(p.read_bytes())
                         for p in sorted(home.rglob("*")) if p.suffix == ".rules"
                         or p.name in ("sources.json", "annotations.json")}
        require(set(log["inputs"]) == {(home/(x+".rules")).relative_to(ROOT).as_posix()
                for x in sources} | {(home/x).relative_to(ROOT).as_posix() for x in
                (["sources.json"] if args.calibrate else ["sources.json", "annotations.json"])},
                "Unexpected files")
        build = ["lake", "build", "Lean4Terms.Domains.Terms.Derivation",
                 "Lean4Terms.Domains.Terms.Probe", "Lean4Terms.Analysis.Finite"]
        agreements.invoke(build, folder=root, name="build", log=log["runs"])
        log["lean"] = agreements.invoke(["lake", "env", "lean", "--version"],
                                        folder=root, name="version", log=log["runs"]).strip()
        items = {}
        for name, data in sources.items():
            key = data["cache"]
            require(key.isalpha() and key.isascii(), "Unsafe key")
            try:
                model.HOME = home
                doc, slots = model.compile_one(name, data, root, log["runs"], False)
            finally:
                model.HOME = OLD
            trial.save(root/(key+"-compiled.json"), doc)
            items[key] = (name, doc, slots)
            if args.inputs_only:
                packet, mapping = trial.prepare(name, doc)
                for view in READINGS:
                    binding.bind(packet["primary"], mapping, annotations[key], view)
            print(key, "roundtrip OK")
        if not args.inputs_only:
            execute(items, root, log, annotations, args.calibrate)
        require(engine() == log["engine"], "Engine changed")
        if not args.calibrate:
            check_seal()
        log["exit_code"] = 0
    finally:
        log["finished_at"] = trial.now().isoformat()
        trial.save(root/"execution.json", log)


if __name__ == "__main__":
    run()
