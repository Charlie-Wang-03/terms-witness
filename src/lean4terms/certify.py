"""Generate checkable finite certificates, referencing the actual compiled clauses."""
from collections import defaultdict
import re

from .analyzers import declaration
from .studies import require


def atom(x):
    require(re.fullmatch(r"\w+", x), "Invalid fact name " + x)
    return ".«" + x + "»"


def ref(x):
    require(re.fullmatch(r"Lean4Terms(\.\w+)+", x["symbol"]), x["symbol"])
    src = f'({x["symbol"]}.rules[{int(x["offset"])}]?)'
    if "omit" in x:
        return f"({src}.map fun r ↦ omitException r {atom(x['omit'])})"
    return src


def values(xs):
    return "[" + ",".join(xs) + "]"


def quote(x):
    require(re.fullmatch(r"\w+", x), "Invalid token " + x)
    return '"' + x + '"'


def lean_sample(sample):
    def item(field, row):
        def encode(k):
            x = row[k]
            if k in ("enabled", "applies", "use", "delegate"):
                return "none" if x is None else "some " + str(x).lower()
            if k == "kind":
                return "." + x
            return str(x) if isinstance(x, list) else quote(x)
        keys = dict(introSteps="norm src dst control enabled", edges="norm src dst control enabled",
                    goals="norm target holder", duties="norm applies accepts",
                    positions="norm kind actor action object window applies",
                    grants="norm issuer recipient scope use delegate",
                    demands="norm root target recipient scope")
        return "⟨" + ", ".join(encode(k) for k in keys[field].split()) + "⟩"
    body = ['name := "slice"', 'assumptions := "conditional"', 'readings := []']
    for field, rows in sample.items():
        if rows:
            data = str(rows) if field == "domain" else values(item(field, r) for r in rows)
            body.append(field + " := " + data)
    return "{" + ", ".join(body) + "}"


def render(meta, result):
    pre = ["import Lean4Terms.Domains.Terms.Probe", "import Lean4Terms.Analysis.Finite"]
    for edition in meta["editions"]:
        module = edition["module"]
        require(re.fullmatch(r"Lean4Terms(\.\w+)+", module), module)
        pre.append("import " + module)
    pre += ["open Lean4Terms.Agreements.Probe", "open Lean4Terms.Analysis.Finite (analyze minimal)",
            "set_option maxRecDepth 8192", "set_option maxHeartbeats 8000000"]
    names, code, tasks = set(), [], defaultdict(list)
    for j, q in enumerate(result["tasks"]):
        tasks[q["table"]].append((j, q))
    tests = []
    last = max(n for n, t in enumerate(result["tables"]) if "active" in t)
    for n, t in enumerate(result["tables"]):
        if "active" not in t:
            continue
        atoms = values(map(atom, t["atoms"]))
        laws = values(f"({atom(a)}, {atom(b)})" for a, b in t["laws"])
        links = values(ref(meta["refs"][i]) for i in t["ids"])
        s, h = f"slice{n}", f"hits{n}"
        code += [f"def {s} : Slice := ⟨{atoms}, {laws}, {links}⟩",
                 f'def {h} : List (List Nat) := {t["active"]}']
        checks = [f'verify {s} {t["invalid"]} {h}']
        for j, q in tasks[n]:
            if q["family"] == "conflict":
                checks.append(f'overlap {h} {q["overlap"]}')
            if q["family"] == "repair":
                checks.append(f'repair {h} {q["banIndex"]} {q["lost"]} {q["retained"]}')
            for p in q.get("pivots", []):
                bit = t["atoms"].index(p["hidden"])
                checks.append(f'pivot {s} {h} {q["positions"]} {bit} {p["yes"]} {p["no"]}')
            if "left" in q:
                args = " ".join(str(q[k]) for k in ("left", "right", "lost", "gained", "retained"))
                checks.append(f"change {s} {h} {args}")
            if "sample" in q:
                namespace = f"Instance{j}"
                name = f"Checked{j}"
                names.add(name)
                code.append(f'def {namespace}.samples : List Lean4Terms.Domains.Finite.Sample := '
                            f'[{lean_sample(q["sample"])}]')
                code.append(declaration(namespace, 0, name, q["certificate"]))
                q["finiteProof"] = name
        tests.extend(checks)
        t["proof"] = f"GuardBatch{n // 20}"
        if (n+1) % 20 == 0 or n == last:
            name = t["proof"]
            code.append(f"theorem {name} : {values(tests)}.all id = true := by decide +kernel")
            code.append("#print axioms " + name)
            names.add(name)
            tests = []
    require(not tests, "Incomplete guard batch")
    return "\n".join(pre + code) + "\n", names
