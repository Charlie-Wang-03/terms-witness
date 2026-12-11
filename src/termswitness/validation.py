"""Structural and cross-reference checks for the current production subset."""
import json
import re
from pathlib import Path
from jsonschema import Draft202012Validator, FormatChecker
from .corpus import ROOT, load_versions, verify as verify_corpus
from .corpus import digest
from .evidence import state as evidence_state
from .ir import infer, evaluate
from .canonical import build as build_canonical, render as render_canonical, _ident


def records(directory):
    return [json.loads(p.read_text(encoding="utf-8")) for p in sorted((ROOT / "data" / directory).glob("*.json"))]


def check_priority(norms):
    by_id = {n["id"]: n for n in norms}
    visited, active = set(), set()
    def visit(ident):
        if ident in active:
            raise ValueError("priority cycle")
        if ident in visited:
            return
        if ident not in by_id:
            raise ValueError("priority references missing norm")
        active.add(ident)
        norm = by_id[ident]
        if norm["overrides_norm_ids"] and norm["priority_basis"] == "none":
            raise ValueError("priority edge lacks basis")
        for other in norm["overrides_norm_ids"]:
            visit(other)
        active.remove(ident)
        visited.add(ident)
    for ident in by_id:
        visit(ident)


def check_canonical_business(dataset, models):
    """Cross-record checks on the canonical 15-kind production projection."""
    rows = dataset["records"]
    ids = [r["id"] for r in rows]
    if len(ids) != len(set(ids)):
        raise ValueError("duplicate canonical record ID")
    by_id = {r["id"]: r for r in rows}
    model_by_id = {m["id"]: m for m in models}
    target_kinds = {
        "company_id": "company", "agreement_id": "agreement",
        "agreement_version_id": "agreement_version", "agreement_version_ids": "agreement_version",
        "canonical_source_reference_id": "source_reference", "source_reference_ids": "source_reference",
        "clause_ids": "clause", "norm_ids": "norm", "interpretation_id": "interpretation",
        "interpretation_ids": "interpretation", "alternative_interpretation_ids": "interpretation",
        "guard_condition_id": "condition", "exception_ids": "exception",
        "overrides_norm_ids": "norm", "priority_source_reference_ids": "source_reference",
        "applies_to_norm_ids": "norm", "property_id": "verification_property",
        "property_ids": "verification_property", "counterexample_ids": "counterexample",
        "proof_artifact_ids": "proof_artifact", "review_record_ids": "review_record",
        "replacement_norm_id": "norm", "supersedes_version_id": "agreement_version",
        "supersedes_finding_id": "finding",
    }
    single = {"company_id", "agreement_id", "agreement_version_id", "canonical_source_reference_id",
              "interpretation_id", "guard_condition_id", "property_id", "replacement_norm_id",
              "supersedes_version_id", "supersedes_finding_id"}
    multi = sorted((set(target_kinds) - single) | {"subject_ids"})
    for row in rows:
        for key in sorted(single):
            target = row.get(key)
            if target is not None and (target not in by_id or by_id[target]["kind"] != target_kinds[key]):
                raise ValueError(f"canonical {row['id']} missing or mistyped {key}: {target}")
        for key in multi:
            for target in row.get(key, []):
                if target not in by_id or (key in target_kinds and by_id[target]["kind"] != target_kinds[key]):
                    raise ValueError(f"canonical {row['id']} missing or mistyped {key}: {target}")
        model_ref = row.get("model_ref")
        if model_ref and (model_ref["registry_path"] != "models/registry.json" or model_ref["model_id"] not in model_by_id):
            raise ValueError("canonical model reference invalid: " + row["id"])
        if row["kind"] == "counterexample":
            model = model_by_id[model_ref["model_id"]]
            signature = {_ident(k): v for k, v in model["input_signature"].items()}
            for assignment in row["assignments"]:
                field = assignment["field"]
                if field not in signature or assignment["sort"] != signature[field]["sort"] or assignment["unit"] != signature[field]["unit"]:
                    raise ValueError("canonical assignment field mismatch: " + row["id"])
        if row["kind"] == "source_reference":
            if by_id[row["agreement_version_id"]]["kind"] != "agreement_version":
                raise ValueError("canonical source version kind mismatch")
            if row["excerpt_status"] == "verified_against_capture" and row["retrieval_status"] != "retrieved":
                raise ValueError("source excerpt lacks retrieved capture")
        if row["kind"] == "finding" and row["status_axes"]["publication"] in ("approved", "published"):
            if not any(by_id[r]["status"] == "approved" and by_id[r]["reviewer"] for r in row["review_record_ids"]):
                raise ValueError("canonical publication approval absent")


def validate(require_evidence=True):
    schema = json.loads((ROOT / "schemas/records.schema.json").read_text(encoding="utf-8"))
    Draft202012Validator.check_schema(schema)
    example = json.loads((ROOT / "examples/records.json").read_text(encoding="utf-8"))
    Draft202012Validator(schema, format_checker=FormatChecker()).validate(example)
    source = verify_corpus("public")
    versions = {v["id"] for v in load_versions()}
    clauses = records("clauses")
    if len(clauses) < 12 or len({c["id"] for c in clauses}) != len(clauses):
        raise ValueError("missing or duplicate clauses")
    for c in clauses:
        if c["agreement_version_id"] not in versions or c["interpretation_status"] not in ("unreviewed", "reviewed", "disputed", "rejected", "stale"):
            raise ValueError("invalid clause reference or state")
    registry = json.loads((ROOT / "models/registry.json").read_text(encoding="utf-8"))
    models = registry["models"]
    if len(models) != 3 or len({m["id"] for m in models}) != 3:
        raise ValueError("three distinct models required")
    for m in models:
        if m["source_version_id"] not in versions or not (ROOT / (m["lean_module"].replace(".", "/") + ".lean")).exists():
            raise ValueError("model source or Lean module missing")
    model_by_id = {m["id"]: m for m in models}
    source_ids = {s["id"] for s in records("sources")}
    conditions = {c["id"]: c for c in records("conditions")}
    exceptions = {e["id"]: e for e in records("exceptions")}
    norms = records("norms")
    norm_ids = {n["id"] for n in norms}
    if len(conditions) < 5 or len(exceptions) < 3 or len(norms) < 3 or len(norm_ids) != len(norms):
        raise ValueError("IR record coverage missing or duplicate")
    check_priority(norms)
    for m in models:
        if m["domain_condition_id"] not in conditions:
            raise ValueError("model domain missing")
    for c in conditions.values():
        model = model_by_id[c["model_id"]]
        sig = {k: (v["sort"], v["unit"]) for k, v in model["input_signature"].items()}
        if infer(c["value"], sig) != ("bool", None) or not set(c["source_reference_ids"]) <= source_ids:
            raise ValueError("condition type or source mismatch")
    for e in exceptions.values():
        model = model_by_id[e["model_id"]]
        sig = {k: (v["sort"], v["unit"]) for k, v in model["input_signature"].items()}
        if infer(e["guard"], sig) != ("bool", None) or not set(e["applies_to_norm_ids"]) <= norm_ids or not set(e["source_reference_ids"]) <= source_ids:
            raise ValueError("exception binding invalid")
    for n in norms:
        if n["model_id"] not in model_by_id or n["guard_condition_id"] not in conditions or not set(n["exception_ids"]) <= set(exceptions):
            raise ValueError("norm binding missing")
        if n["modality"] not in ("timing_condition", "obligation", "explicit_permission", "prohibition", "power", "claim_right", "immunity"):
            raise ValueError("invalid norm modality")
        if n["modality"] == "timing_condition" and n["definition_nature"] != "timing_criterion":
            raise ValueError("timing criterion misclassified")
    domains = {"apple.trial.deadline": {"cancel_second": 0, "trial_end_second": 86400},
               "microsoft.activity": {"pastTwoYears": True, "activeSubscription": False, "otherException": False},
               "microsoft.closure": {"elapsed": 0, "window": 30}}
    for m in models:
        sig = {k: (v["sort"], v["unit"]) for k, v in m["input_signature"].items()}
        if evaluate(conditions[m["domain_condition_id"]]["value"], domains[m["id"]], sig) is not True:
            raise ValueError("model domain lacks satisfying fixture")
    properties = records("properties")
    interpretation_ids = {i["id"] for i in records("interpretations")}
    if len(properties) < 3 or any(p["model_id"] not in model_by_id or p["interpretation_id"] not in interpretation_ids for p in properties):
        raise ValueError("property binding missing")
    proof = json.loads((ROOT / "proofs/registry.json").read_text(encoding="utf-8"))["declarations"]
    if len(proof) < 12 or len({p["name"] for p in proof}) != len(proof):
        raise ValueError("insufficient or duplicate proof declarations")
    ids = {m["id"] for m in models}
    for p in proof:
        if p["model_id"] not in ids or p["source_version_id"] not in versions or not (ROOT / p["file"]).exists():
            raise ValueError("proof mapping missing")
    artifacts = {a["id"]: a for a in records("proof_artifacts")}
    if len(artifacts) != len(proof):
        raise ValueError("proof artifact coverage missing")
    for p in proof:
        artifact = artifacts.get(p["proof_artifact_id"])
        if artifact is None or artifact["theorem_name"] != p["name"] or (require_evidence and artifact["source_sha256"] != digest((ROOT / p["file"]).read_bytes())):
            raise ValueError("proof artifact stale or mismapped: " + p["name"])
        log = ROOT / artifact["execution_log"]
        if require_evidence and (not log.exists() or digest(log.read_bytes()) != artifact["execution_sha256"]):
            raise ValueError("proof execution attestation missing or changed")
    findings = records("findings")
    if len(findings) != 3 or len({f["id"] for f in findings}) != 3:
        raise ValueError("three distinct case observations required")
    counterexamples = {c["id"] for c in records("counterexamples")}
    reviews = records("reviews")
    clause_ids = {c["id"] for c in clauses}
    for f in findings:
        axes = f["status_axes"]
        if axes["proof"] not in ("pending", "solver_only", "kernel_checked", "failed", "stale") or axes["semantic"] not in ("unreviewed", "reviewed", "disputed", "rejected", "stale") or axes["legal"] not in ("not_applicable", "not_assessed", "professional_review_pending", "professionally_reviewed", "disputed", "stale") or axes["publication"] not in ("draft", "internal_review", "approved", "published", "withdrawn", "superseded"):
            raise ValueError("invalid four-axis status")
        if not set(f["clause_ids"]) <= clause_ids or f["counterexample_id"] not in counterexamples or not set(f["proof_artifact_ids"]) <= set(artifacts):
            raise ValueError("finding reference missing")
        if require_evidence and evidence_state(f) != "current":
            raise ValueError("finding evidence stale: " + f["id"])
        if axes["publication"] in ("approved", "published") and not any(r["status"] == "approved" and f["id"] in r["subjects"] and r["reviewer"] for r in reviews):
            raise ValueError("publication lacks actual review approval")
        if "F6" in f["taxonomy"] and axes["legal"] != "professionally_reviewed" and axes["publication"] in ("approved", "published"):
            raise ValueError("F6 publication lacks professional review")
    canonical = build_canonical()
    Draft202012Validator(schema, format_checker=FormatChecker()).validate(canonical)
    canonical_path = ROOT / "data/records.json"
    if not canonical_path.exists() or canonical_path.read_text(encoding="utf-8") != render_canonical():
        raise ValueError("canonical production baseline missing or differs")
    check_canonical_business(canonical, models)
    return {"status": "passed", "source": source, "clauses": len(clauses), "models": len(models), "registered_declarations": len(proof),
            "observations": len(findings), "schema_example_records": len(example["records"]),
            "canonical_production_records": len(canonical["records"]), "scope": "15-kind canonical production schema and cross-reference checks; independent semantic review pending"}
