"""Historical observation bootstrap; overwrites on explicit request, without claiming semantic review."""
import argparse
import json
from pathlib import Path
from lean4terms.corpus import ROOT, load_versions, digest
from lean4terms.evidence import fingerprint


def write(directory, name, payload):
    target = ROOT / "data" / directory / (name + ".json")
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")


def main(*, replace_reviewed_data=False):
    if not replace_reviewed_data:
        raise SystemExit("historical bootstrap: pass --replace-reviewed-data to rewrite observation records")
    versions = {v["agreement_id"]: v["id"] for v in load_versions()}
    cases = [
        {"id": "trial", "title": "Apple free trial equality boundary", "agreement": "apple-media-us", "model": "apple.trial.deadline",
         "model_file": "Lean4Terms/Corporations/Apple/MediaServices/US/Terms/Updated20260914H991f0f7c/Deadline.lean", "interpretations": ["interpretation.apple.inclusive"],
         "clauses": ["apple.free_trial.cutoff", "apple.free_trial.type", "apple.home_country"],
         "assumptions": ["US English adult personal consumer", "Apple Media Services subscription free trial before first paid charge", "cancel is an effective event, measured in integer seconds from trial start"],
         "scenario": "A cancellation effective exactly 24 hours before the trial ends satisfies the inclusive timing criterion. A deliberately strict implementation mutation rejects equality.",
         "observation_type": "model_issue", "taxonomy": ["F4"], "query": "A_boundary", "lean_witness": "Lean4Terms.Generated.trialWitness",
         "limitation": "No refund, actual charge, or late cancellation entitlement is inferred."},
        {"id": "activity", "title": "Microsoft subscription exception in inactivity model", "agreement": "microsoft-activity-policy", "model": "microsoft.activity",
         "model_file": "Lean4Terms/Corporations/Microsoft/Account/US/ActivityPolicy/Effective20190830Hc9f0d74c/Activity.lean", "interpretations": ["interpretation.microsoft.activity"],
         "clauses": ["msa.activity.base", "msa.activity.longer", "msa.activity.separate", "activity.exception.subscription", "activity.exception.purchase", "activity.locked.branch", "activity.exception.legal"],
         "assumptions": ["US English adult personal Microsoft account", "unlocked account and only the selected inactivity trigger", "pastTwoYears is a reviewed applicable calendar-window predicate, not 730 elapsed days", "otherException=false means reviewed absence; missing facts remain unknown"],
         "scenario": "With an active associated Microsoft subscription, a naive elapsed-window-only trigger misclassifies the selected inactivity closure ground.",
         "observation_type": "model_issue", "taxonomy": ["F3"], "query": "B_omitted_exception", "lean_witness": "Lean4Terms.Generated.activityWitness",
         "limitation": "Other closure grounds and separate Outlook or OneDrive rules are outside this model."},
        {"id": "closure", "title": "Microsoft voluntary closure endpoint sensitivity", "agreement": "microsoft-msa-us", "model": "microsoft.closure",
         "model_file": "Lean4Terms/Corporations/Microsoft/Account/US/ServicesAgreement/Effective20260930H87c0e478/Closure.lean", "interpretations": ["interpretation.microsoft.closure.exclusive", "interpretation.microsoft.closure.inclusive"],
         "clauses": ["msa.closure.request", "msa.closure.choice", "msa.closure.recovery", "msa.closure.expiry", "msa.closure.retention"],
         "assumptions": ["US English adult personal account", "user-initiated closure with selected 30 or 60 day window", "elapsed is an exact abstract day coordinate", "login means completed authentication and restoration requirements", "local request IDs invalidate old timers"],
         "scenario": "At the exact selected deadline, exclusive and inclusive suspension-window interpretations yield different local transition results.",
         "observation_type": "interpretation_sensitivity", "taxonomy": ["F2"], "query": "C_endpoint", "lean_witness": "Lean4Terms.Generated.closureWitness",
         "limitation": "The text does not settle timestamp endpoint convention; this is no claim of actual closure behavior or universal account finality."},
    ]
    explanations = {
        "interpretation.apple.inclusive": "Inclusive at exactly 24 hours for the free-trial timing criterion; strict inequality is a test mutation.",
        "interpretation.microsoft.activity": "An active associated subscription suppresses the selected inactivity trigger; other grounds are separate.",
        "interpretation.microsoft.closure.exclusive": "Suspension ends at the exact selected deadline; login then is outside the local window.",
        "interpretation.microsoft.closure.inclusive": "Suspension includes the exact selected deadline; login then is within the local window.",
    }
    for ident, summary in explanations.items():
        write("interpretations", ident, {"kind": "interpretation", "id": ident, "summary": summary,
                                          "review_status": "unreviewed", "independent_review": "pending"})
    search = json.loads((ROOT / "smt/results.json").read_text(encoding="utf-8"))
    by_query = {r["id"]: r for r in search["results"]}
    proof = json.loads((ROOT / "proofs/registry.json").read_text(encoding="utf-8"))["declarations"]
    runs = sorted((ROOT / "artifacts/runs").glob("verify-*/execution.json"))
    if not runs:
        raise ValueError("run formal verification first")
    execution = json.loads(runs[-1].read_text(encoding="utf-8"))
    if execution["status"] != "passed" or set(execution["axioms"]) != {p["name"] for p in proof}:
        raise ValueError("formal audit unavailable")
    attestation = ROOT / "artifacts/attestations/Lean4Terms"
    attestation.mkdir(parents=True, exist_ok=True)
    for name in ("execution.json", "build.log", "axioms.log"):
        (attestation / name).write_bytes((runs[-1].parent / name).read_bytes())
    for p in proof:
        path = p["file"]
        artifact = {"kind": "proof_artifact", "id": p["proof_artifact_id"], "theorem_name": p["name"],
                    "source_file": path, "source_version_id": p["source_version_id"],
                    "interpretation_id": p["interpretation_id"], "tool": "Lean 4.36.0",
                    "command": "lake build && lake env lean Lean4Terms/AxiomAudit.lean",
                    "result": "kernel_checked", "observed_axioms": execution["axioms"][p["name"]],
                    "source_sha256": digest((ROOT / path).read_bytes()),
                    "execution_sha256": digest((attestation / "execution.json").read_bytes()),
                    "execution_log": "artifacts/attestations/Lean4Terms/execution.json",
                    "semantic_review": "pending"}
        write("proof_artifacts", artifact["id"], artifact)
    for case in cases:
        c = case["id"]
        result = by_query[case["query"]]
        if result["status"] != "sat":
            raise ValueError("missing SAT query " + c)
        relevant = [p for p in proof if p["model_id"] == case["model"]]
        paths = ["uv.lock", "lean-toolchain", "proofs/registry.json", "models/registry.json", "smt/results.json",
                 "src/lean4terms/search.py", "src/lean4terms/verify.py", "src/lean4terms/evaluate.py",
                 "src/lean4terms/generate.py", "src/lean4terms/ir.py", "src/lean4terms/validation.py",
                 "src/lean4terms/canonical.py",
                 "scripts/seed_observations.py",
                 "Lean4Terms/Generated/Witnesses.lean", case["model_file"],
                 "data/versions/" + versions[case["agreement"]] + ".json"]
        for directory in ("conditions", "exceptions", "norms", "properties", "jurisdictions"):
            paths.extend(str(p.relative_to(ROOT)).replace("\\", "/") for p in (ROOT / "data" / directory).glob("*.json"))
        for key in case["clauses"]:
            paths += ["data/clauses/" + key + ".json", "data/sources/" + key + ".json"]
        for ident in case["interpretations"]:
            paths.append("data/interpretations/" + ident + ".json")
        write("counterexamples", c, {"kind": "counterexample", "id": "counterexample." + c,
                                     "query_id": case["query"], "query_sha256": result["query_sha256"],
                                     "assignments": result["values"], "replay_status": "passed",
                                     "lean_witness": case["lean_witness"], "scope": case["assumptions"]})
        finding = {"kind": "finding", "id": "finding." + c, "title": case["title"],
                   "finding_type": case["observation_type"], "taxonomy": case["taxonomy"],
                   "agreement_version_ids": [versions[case["agreement"]]],
                   "clause_ids": ["clause." + key for key in case["clauses"]],
                   "interpretation_ids": case["interpretations"], "model_id": case["model"],
                   "assumptions": case["assumptions"], "scenario": case["scenario"],
                   "limitation": case["limitation"], "counterexample_id": "counterexample." + c,
                   "proof_artifact_ids": [p["proof_artifact_id"] for p in relevant],
                   "evidence_status": "kernel_checked", "dependency_paths": paths,
                   "dependency_sha256": fingerprint(paths),
                   "status_axes": {"proof": "kernel_checked", "semantic": "unreviewed",
                                   "legal": "not_assessed", "publication": "draft"},
                   "actual_company_defect_claim": False,
                   "reproduce": ["uv run lean4terms search --all --check", "uv run lean4terms verify --all"]}
        write("findings", c, finding)
        write("reviews", c, {"kind": "review_record", "id": "review." + c,
                              "subjects": [finding["id"]] + case["interpretations"],
                              "review_type": "independent_semantic", "status": "pending",
                              "reviewer": None, "decided_at": None,
                              "note": "No independent person has reviewed the source-to-model mapping."})
    print("3 observations, 3 counterexamples, 4 interpretations,", len(proof), "proof artifacts; semantic review pending")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replace-reviewed-data", action="store_true")
    main(replace_reviewed_data=parser.parse_args().replace_reviewed_data)
