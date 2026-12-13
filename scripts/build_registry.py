"""Initial formal declaration registry from reviewed model files.

Historical bootstrap. Run with --replace-reviewed-data after reviewed model
edits, then review the diff. Verification treats the JSON as a baseline.
"""
import argparse
import json
import re
from pathlib import Path
from lean4terms.corpus import ROOT, load_versions


def main(*, replace_reviewed_data=False):
    if not replace_reviewed_data:
        raise SystemExit("historical bootstrap: pass --replace-reviewed-data to rewrite registries")
    versions = {v["agreement_id"]: v["id"] for v in load_versions()}
    specs = [
        ("apple.trial.deadline", "Lean4Terms/Corporations/Apple/MediaServices/US/Terms/Updated20260914H991f0f7c/Deadline.lean", "Trial", "apple-media-us", "interpretation.apple.inclusive"),
        ("microsoft.activity", "Lean4Terms/Corporations/Microsoft/Account/US/ActivityPolicy/Effective20190830Hc9f0d74c/Activity.lean", "Activity", "microsoft-activity-policy", "interpretation.microsoft.activity"),
        ("microsoft.closure", "Lean4Terms/Corporations/Microsoft/Account/US/ServicesAgreement/Effective20260930H87c0e478/Closure.lean", "Closure", "microsoft-msa-us", "interpretation.microsoft.closure.exclusive"),
    ]
    models = []
    proofs = []
    for model_id, file, namespace, agreement, interpretation in specs:
        models.append({"id": model_id, "implementation": "handwritten", "lean_module": file.replace("/", ".").removesuffix(".lean"),
                       "source_version_id": versions[agreement], "interpretation_ids": [interpretation] + (["interpretation.microsoft.closure.inclusive"] if namespace == "Closure" else []),
                       "scope": "US English adult personal consumer; scenario-limited", "review_status": "unreviewed"})
        text = (ROOT / file).read_text(encoding="utf-8")
        for name in re.findall(r"^theorem\s+(\w+)", text, re.M):
            proofs.append({"name": f"Lean4Terms.{namespace}.{name}", "file": file,
                           "model_id": model_id, "source_version_id": versions[agreement],
                           "interpretation_id": interpretation, "proof_artifact_id": "proof." + namespace.lower() + "." + name})
    file = "Lean4Terms/Generated/Witnesses.lean"
    for name, model_id, agreement, interpretation in [
        ("trialWitness", "apple.trial.deadline", "apple-media-us", "interpretation.apple.inclusive"),
        ("activityWitness", "microsoft.activity", "microsoft-activity-policy", "interpretation.microsoft.activity"),
        ("closureWitness", "microsoft.closure", "microsoft-msa-us", "interpretation.microsoft.closure.exclusive"),
    ]:
        proofs.append({"name": "Lean4Terms.Generated." + name, "file": file, "model_id": model_id,
                       "source_version_id": versions[agreement], "interpretation_id": interpretation,
                       "proof_artifact_id": "proof.witness." + name})
    for path, payload in [("models/registry.json", {"schema_version": "0.1.0", "models": models}),
                          ("proofs/registry.json", {"schema_version": "0.1.0", "declarations": proofs})]:
        target = ROOT / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8", newline="\n")
    print(len(models), "models", len(proofs), "formal declarations")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replace-reviewed-data", action="store_true")
    main(replace_reviewed_data=parser.parse_args().replace_reviewed_data)
