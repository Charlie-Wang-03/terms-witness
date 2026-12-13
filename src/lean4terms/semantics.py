"""Replay decision boundaries, retaining evidence gaps and counterfactual controls."""
import json
import re

from . import agreements, studies
from .corpus import ROOT, rule_source
from .studies import load, module_path, require

REGISTRY = load(ROOT / "research/semantics/registry.json")


def symbol(short):
    prefix, _, tail = short.partition(".")
    return (agreements.namespace(prefix) + "." + tail if prefix in studies.SOURCES
            else "Lean4Terms." + short)


def structure():
    paths = set()
    require(bool(REGISTRY), "Missing semantic comparisons")
    for key, row in REGISTRY.items():
        module = row["module"]
        path = module_path(module)
        body = path.read_text(encoding="utf-8")
        names = re.findall(r"^theorem (\w+)", body, re.M)
        require(module.startswith("Lean4Terms.Analysis.") and "namespace " + module + "\n" in body
                and names and names == list(row["proofs"]) and row["interpretation"].strip()
                and set(row["norms"]) <= studies.RULES.keys() and re.fullmatch("[a-z]+", key),
                "Semantic registry mismatch " + key)
        for deps in row["proofs"].values():
            require(deps and all(re.fullmatch(r"\w+(\.\w+)+", d) for d in deps), key)
        paths.add(path.relative_to(ROOT).as_posix())
    require(len(paths) == len(REGISTRY), "Duplicate semantic comparison")
    return paths


EXPORT = """open Lean Lean4Terms.Semantics Lean4Terms.Analysis
open AgreementEvidence AccountProcess CollectionTiming ComponentRoutes CopyEvidence
open {F}.CollectionScope
def sampleLabel {α : Type} [Repr α] (x : α) : String := ((reprStr x).splitOn ".").getLast!
def status (s : Support) : Json :=
  toJson (if s.pro then (if s.con then "disputed" else "yes")
          else if s.con then "no" else "absent")
def rules : Json := toJson <|
  [(baseFacts, Support.yes), (signed [] [], .yes), (baseFacts, .absent), (baseFacts, .no),
   (signed [.«个人用途», .«合法使用», .«商业用途»] [.«许可已撤销», .«商业用途»], .yes)].map fun (s, dom) ↦
    let rows := license s dom
    Json.mkObj [("decision", toJson (sampleLabel (decision rows))),
      ("domain", status dom), ("commercial", status (s .«商业用途»)),
      ("rules", toJson <| rows.map fun (r : Finding) ↦ Json.mkObj [("source", toJson r.source),
        ("force", toJson (sampleLabel r.force)), ("gate", status r.gate), ("active", status r.active)])]
def account : Json := toJson <| [holder, other, administrator].map fun s ↦
  Json.mkObj [("principal", toJson s.principal), ("serial", toJson s.account.serial),
    ("phone", toJson s.phone), ("filing", status (filing s)),
    ("cooperative", toJson ((run (process (filing s)) .live success).map sampleLabel)),
    ("applyOnly", toJson ((run (process (filing s)) .live [.apply]).map sampleLabel))]
def renewal : Json := toJson <|
  [scheduled 0 217, scheduled 24 215, scheduled 24 216, scheduled 24 217,
    scheduled 241 217].map fun b ↦
    let guard := fun standing ↦ if b.wellTimed then Support.ofBool (keeps b standing)
                                else Support.absent
    Json.mkObj [("expiry", toJson b.expiry), ("lead", toJson b.lead),
      ("cancel", toJson b.cancel), ("valid", toJson b.wellTimed),
      ("order", if b.wellTimed then toJson b.order else Json.null),
      ("standing", status (guard true)), ("individual", status (guard false)),
      ("agreement", toJson (sampleLabel (readings b)))]
def funds : Json := toJson <|
  [[], [.consume 1], [.consume 1, .post], [.consume 1, .post, .authorize, .instruct, .debit]].map
    fun es ↦ Json.mkObj [("events", toJson (es.map sampleLabel)),
      ("result", toJson <| (run postEntry {cash := 0} es).map fun b ↦ Json.mkObj [
        ("cash", toJson b.cash), ("metered", toJson b.metered), ("invoiced", toJson b.invoiced)])]
def grant : Json := toJson <|
  [dossier 6 2, dossier 7 2, dossier 6 4, {dossier 6 4 with complete := false}].map fun d ↦
    Json.mkObj [("component", toJson d.use.component), ("creator", toJson d.creator),
      ("issuers", toJson (d.paths.map fun p ↦ p.map Grant.issuer)), ("complete", toJson d.complete),
      ("coarse", toJson (coarse d)), ("pathEvidence", status d.evidence)]
def erasure : Json := toJson <|
  [delivered, done, certified].flatMap fun s ↦ [2, 3].map fun recipient ↦
    let addr : Address := ⟨recipient, 7⟩
    let matchesTarget := addr == s.copy.address
    Json.mkObj [("target", toJson recipient), ("recipient", toJson s.copy.address.recipient),
      ("serial", toJson addr.serial), ("receipt", toJson (sampleLabel s.receipt)),
      ("presentInModel", toJson s.copy.present), ("matches", toJson matchesTarget),
      ("removalEvidence", status (evidenceAt addr s))]
"""


def inspect(case=None, folder=None, log=None):
    structure()
    require(case is None or case in REGISTRY, "Choose " + ", ".join(REGISTRY))
    modules = [r["module"] for r in REGISTRY.values()]
    agreements.invoke(["lake", "build", *modules], folder=folder, name="semantic-build", log=log)
    items = REGISTRY if case is None else {case: REGISTRY[case]}
    source = "import Lean\n" + "".join(f"import {m}\n" for m in modules)
    source += agreements.EXPORT
    source += EXPORT.replace("{F}", agreements.namespace("F"))
    expected, result = {}, {}
    for key, row in items.items():
        norms = {n: dict(version=studies.SOURCES[rule_source(n)], **studies.RULES[n])
                 for n in row["norms"]}
        proofs = {row["module"] + "." + p: [symbol(d) for d in deps]
                  for p, deps in row["proofs"].items()}
        result[key] = dict(interpretation=row["interpretation"], proofs=proofs, norms=norms)
        source += f'#eval IO.println (toJson ("{key}", {key})).compress\n'
        clauses = sorted({symbol(dep) for deps in row["proofs"].values() for dep in deps
                          if re.fullmatch(r"[BD]\.art\w+", dep)})
        expr = ", ".join(f"exportClause {n}" for n in clauses)
        source += f'#eval IO.println (toJson (("{key}-clauses", [{expr}]) : String × List Json)).compress\n'
        expected.update(proofs)
    if folder is not None:
        source += agreements.REACH
        for name in expected:
            source += f"#print axioms {name}\nrun_cmd logInfo (traceClaim (← getEnv) `{name} true).compress\n"
    raw = agreements.invoke(["lake", "env", "lean", "--stdin"], source, folder, "semantic", log)
    values = studies.unique(json.loads(s) for s in raw.splitlines() if s.startswith("["))
    for key in items:
        result[key]["rows"] = values.pop(key)
        result[key]["clauses"] = values.pop(key + "-clauses")
        require(result[key]["rows"], "Missing comparison " + key)
    if folder is None:
        return dict(review="draft", scope="model inputs, not observations", comparisons=result)
    from .analyzers import audit as audit_axioms
    deps = audit_axioms(raw, set(expected))
    require(values.keys() == expected.keys(), "Missing semantic dependency trace")
    for name, needed in expected.items():
        missing = set(needed) - set(values[name])
        require(not missing, name + " disconnected: " + str(missing))
    return dict(proofs=len(expected), axioms=deps, comparisons=result, runs=log)


def audit(folder):
    return inspect(folder=folder, log={})
