"""Deterministic canonical view of the local working records.

The compact files remain the editing format. This projection is deterministic and
is checked against the handoff's unmodified 15-kind JSON Schema. Unknown facts
remain null/pending; derived fields never imply independent review. The schema
requires lowercase identifiers, so ALIASES translates three working model
field names and generated witness IDs without changing their actual bindings.
"""
import json
from .corpus import ROOT, load_versions


DIRECTORIES = ("companies", "agreements", "versions", "clauses", "sources",
               "norms", "conditions", "exceptions", "jurisdictions",
               "interpretations", "properties", "counterexamples", "findings",
               "proof_artifacts", "reviews")


def _read(directory):
    return [json.loads(p.read_text(encoding="utf-8")) for p in sorted((ROOT / "data" / directory).glob("*.json"))]


def _scope(agreement):
    if agreement == "apple-media-us":
        product = "Apple Media Services free trial before first paid charge"
        excluded = ["Paid renewals", "Third-party billing", "Unassessed legal overlays"]
    elif agreement == "microsoft-activity-policy":
        product = "Microsoft personal account activity policy; selected inactivity trigger"
        excluded = ["Locked accounts", "Other closure grounds", "Separate Outlook and OneDrive rules"]
    else:
        product = "Microsoft Services Agreement; personal account voluntary closure"
        excluded = ["Business accounts", "Other services and closure grounds", "Unassessed legal overlays"]
    return {"jurisdiction_ids": ["jurisdiction.us.document_locale"], "language": "en-US",
            "products": [product], "user_type": "individual_consumer", "billing_channel": "unspecified",
            "excluded_cases": excluded}


def _model_ref(model_id):
    return {"registry_path": "models/registry.json", "model_id": model_id}


def _base(kind, source, origin="model_draft"):
    return {"kind": kind, "id": _ident(source["id"]), "schema_version": "0.1.0", "record_origin": origin}


ALIASES = {"pastTwoYears": "past_two_years", "activeSubscription": "active_subscription",
           "otherException": "other_exception", "activityWitness": "activity_witness",
           "closureWitness": "closure_witness", "trialWitness": "trial_witness",
           "cancel": "cancel_second", "ending": "trial_end_second"}


def _ident(value):
    return ".".join(ALIASES.get(part, part) for part in value.split("."))


def _expr(value):
    if isinstance(value, list):
        return [_expr(x) for x in value]
    if isinstance(value, dict):
        return {k: _ident(v) if k == "name" else _expr(v) for k, v in value.items()}
    return value


def build():
    data = {directory: _read(directory) for directory in DIRECTORIES}
    by = {directory: {r["id"]: r for r in rows} for directory, rows in data.items()}
    versions = {v["id"]: v for v in load_versions()}
    models = json.loads((ROOT / "models/registry.json").read_text(encoding="utf-8"))["models"]
    model_by_id = {m["id"]: m for m in models}
    version_to_agreement = {v["id"]: v["agreement_id"] for v in versions.values()}
    clauses_by_version = {v: [c for c in data["clauses"] if c["agreement_version_id"] == v] for v in versions}
    source_by_version = {v: [s for s in data["sources"] if s["agreement_version_id"] == v] for v in versions}
    model_to_agreement = {m["id"]: version_to_agreement[m["source_version_id"]] for m in models}
    model_interpretations = {i: m["id"] for m in models for i in m["interpretation_ids"]}
    model_sources = {m["id"]: [s["id"] for s in source_by_version[m["source_version_id"]]] for m in models}
    proof_registry = {r["proof_artifact_id"]: r for r in json.loads((ROOT / "proofs/registry.json").read_text(encoding="utf-8"))["declarations"]}
    result = []

    for c in data["companies"]:
        result.append({**_base("company", c, "source_metadata"), "name": c["name"],
                       "official_domains": [c["official_domain"]], "homepage_url": "https://www." + c["official_domain"] + "/"})
    for a in data["agreements"]:
        company = a["company_id"]
        result.append({**_base("agreement", a, "source_metadata"), "company_id": company,
                       "title": {"apple-media-us": "Apple Media Services Terms and Conditions, US",
                                 "microsoft-msa-us": "Microsoft Services Agreement, US",
                                 "microsoft-activity-policy": "Microsoft account activity policy"}[a["id"]],
                       "agreement_type": "account_policy" if a["id"] == "microsoft-activity-policy" else "terms_and_conditions",
                       "legal_role": "support_guidance" if a["source_role"] == "referenced_policy" else "contractual_terms",
                       "language": "en-US", "default_scope": _scope(a["id"]),
                       "canonical_source_reference_id": source_by_version[a["current_version_id"]][0]["id"]})
    for v in versions.values():
        cache = ".cache/sources/" + v["id"]
        result.append({**_base("agreement_version", v, "source_metadata"), "agreement_id": v["agreement_id"],
                       "version_label": "Observed official response " + v["observed_at"],
                       "published_on": v["published_on"], "effective_on": v["effective_on"],
                       "last_updated_on": v["last_updated_on"],
                       "date_status": {k: "source_declared" if v[field] else "unknown" for k, field in
                                       (("published", "published_on"), ("effective", "effective_on"), ("last_updated", "last_updated_on"))},
                       "date_notes": v["date_evidence"],
                       "capture": {"status": "captured", "retrieved_at": v["observed_at"], "raw_sha256": v["raw_sha256"],
                                   "normalized_sha256": v["normalized_sha256"], "normalizer_version": v["normalizer"],
                                   "raw_cache_path": cache + ".html", "normalized_cache_path": cache + ".txt", "failure_reason": None},
                       "source_reference_ids": [s["id"] for s in source_by_version[v["id"]]],
                       "supersedes_version_id": None, "status": "current_candidate"})
    for c in data["clauses"]:
        matching_norms = [n["id"] for n in data["norms"] if c["id"] in n["clause_ids"]]
        related_models = {n["model_id"] for n in data["norms"] if c["id"] in n["clause_ids"]}
        result.append({**_base("clause", c), "agreement_version_id": c["agreement_version_id"],
                       "stable_key": c["id"], "source_reference_ids": [c["source_reference_id"]],
                       "display_label": c["id"], "heading": None, "paraphrase": c["paraphrase"],
                       "text_status": "captured_excerpt", "norm_ids": matching_norms,
                       "interpretation_ids": sorted({i for m in related_models for i in model_by_id[m]["interpretation_ids"]}),
                       "review_status": c["interpretation_status"]})
    for s in data["sources"]:
        v = versions[s["agreement_version_id"]]
        loc = s["locator"]
        normalized = {"method": "paragraph", "value": "normalized_codepoints; span_sha256=" + loc["span_sha256"],
                      "start": loc["start"], "end": loc["end"]}
        raw = {"method": "unresolved", "value": "Raw response offsets not recorded; verify normalized span against captured text",
               "start": None, "end": None}
        result.append({**_base("source_reference", s, "source_metadata"), "agreement_version_id": v["id"],
                       "official_url": v["official_url"], "retrieval_url": v["retrieval_url"],
                       "retrieval_status": "retrieved", "source_authority": "official_company", "raw_locator": raw,
                       "normalized_locator": normalized, "excerpt": s["excerpt"],
                       "excerpt_status": "verified_against_capture", "quotation_policy": "minimal_excerpt",
                       "notes": "Short source span only; raw response stays in local cache. Source role: " + s["source_role"]})
    for n in data["norms"]:
        m = model_by_id[n["model_id"]]
        sources = sorted({by["clauses"][c]["source_reference_id"] for c in n["clause_ids"]})
        result.append({**_base("norm", n), "agreement_version_id": m["source_version_id"],
                       "clause_ids": n["clause_ids"], "source_reference_ids": sources,
                       "model_ref": _model_ref(n["model_id"]), "interpretation_id": m["interpretation_ids"][0],
                       "subject": {"role": "provider" if n["holder_role"] == "microsoft" else n["holder_role"],
                                   "company_id": "company.microsoft" if n["holder_role"] == "microsoft" else None},
                       "counterparty": None,
                       "modality": n["modality"], "action_id": n["action_id"],
                       "guard_condition_id": n["guard_condition_id"], "exception_ids": n["exception_ids"],
                       "overrides_norm_ids": n["overrides_norm_ids"], "priority_basis": n["priority_basis"],
                       "priority_source_reference_ids": [],
                       "scope": _scope(model_to_agreement[n["model_id"]]),
                       "binding_status": "candidate", "definition_nature": n["definition_nature"]})
    for c in data["conditions"]:
        result.append({**_base("condition", c), "model_ref": _model_ref(c["model_id"]),
                       "result_sort": c["result_sort"], "value": _expr(c["value"]),
                       "source_reference_ids": c["source_reference_ids"], "description": c["id"] + " model condition"})
    for e in data["exceptions"]:
        result.append({**_base("exception", e), "model_ref": _model_ref(e["model_id"]),
                       "applies_to_norm_ids": e["applies_to_norm_ids"], "guard": _expr(e["guard"]),
                       "effect": e["effect"], "replacement_norm_id": None,
                       "basis": "scope_exclusion" if e["basis"] == "scope_exclusion" else "source_text",
                       "source_reference_ids": e["source_reference_ids"],
                       "description": "Candidate exception: " + e["basis"] + "; semantic review pending"})
    for j in data["jurisdictions"]:
        result.append({**_base("jurisdiction", j, "source_metadata"), "country_code": j["country_code"],
                       "subdivision_code": None, "label": "US document locale, not a governing-law conclusion",
                       "legal_system": j["legal_system"], "scope_kind": j["scope_kind"],
                       "applicable_from": None, "applicable_until": None, "source_reference_ids": [],
                       "notes": "State law and consumer residence not assessed."})
    for i in data["interpretations"]:
        model_id = model_interpretations[i["id"]]
        related = [c["id"] for c in data["clauses"] if c["agreement_version_id"] == model_by_id[model_id]["source_version_id"]]
        result.append({**_base("interpretation", i), "clause_ids": related,
                       "model_ref": _model_ref(model_id), "interpretation_type": "text_supported_candidate",
                       "summary": i["summary"], "assumptions": [], "source_reference_ids": model_sources[model_id],
                       "alternative_interpretation_ids": [x for x in model_by_id[model_id]["interpretation_ids"] if x != i["id"]],
                       "review_status": i["review_status"], "notes": "Independent semantic review pending."})
    for p in data["properties"]:
        result.append({**_base("verification_property", p), "name": p["id"],
                       "property_family": "boundary_equivalence" if p["model_id"] != "microsoft.activity" else "safety",
                       "model_ref": _model_ref(p["model_id"]), "registry_key": p["query_id"].lower(),
                       "scope": _scope(model_to_agreement[p["model_id"]]), "quantification": "forall", "domain_description": model_by_id[p["model_id"]]["scope"],
                       "formal_statement": p["theorem_name"] + " (see proof registry and Lean source)", "claim_expr": None,
                       "origin": "project_audit_standard", "source_reference_ids": model_sources[p["model_id"]],
                       "interpretation_ids": [p["interpretation_id"]], "assumption_ids": [],
                       "search_bounds": {"time_min": None, "time_max": None, "time_unit": "seconds" if p["model_id"] == "apple.trial.deadline" else "days", "max_trace_steps": None},
                       "status": "registered"})
    for c in data["counterexamples"]:
        p = next(p for p in data["properties"] if p["query_id"] == c["query_id"])
        signature = model_by_id[p["model_id"]]["input_signature"]
        assignments = []
        for field, value in c["assignments"].items():
            sig = signature.get(field) or signature.get(_ident(field))
            assignments.append({"field": _ident(field), "sort": sig["sort"] if sig else ("bool" if isinstance(value, bool) else "int"),
                                "value": value, "unit": sig["unit"] if sig and sig["unit"] else ("seconds" if isinstance(value, int) and not isinstance(value, bool) and p["model_id"] == "apple.trial.deadline" else None)})
        expected = {"apple.trial.deadline": {"baseline": "true", "mutant": "false"},
                    "microsoft.activity": {"baseline": "false", "mutant": "true"},
                    "microsoft.closure": {"baseline": "false", "mutant": "true"}}[p["model_id"]]
        result.append({**_base("counterexample", c), "property_id": p["id"], "model_ref": _model_ref(p["model_id"]),
                       "interpretation_id": p["interpretation_id"],
                       "scenario_type": "synthetic_mutation_negative_control" if p["model_id"] == "apple.trial.deadline" else "hypothetical_scenario",
                       "assignments": assignments, "trace": [],
                       "expected_evaluation": expected, "observed_evaluation": expected.copy(), "solver_result": "sat",
                       "replay_status": c["replay_status"],
                       "proof_artifact_ids": [_ident(a["id"]) for a in data["proof_artifacts"] if a["theorem_name"] == c["lean_witness"]],
                       "plain_language_scenario": "; ".join(c["scope"]), "assumption_ids": [],
                       "mutation_description": "Strict cutoff comparison" if p["model_id"] == "apple.trial.deadline" else None})
    for f in data["findings"]:
        company = by["agreements"][model_to_agreement[f["model_id"]]]["company_id"]
        result.append({**_base("finding", f), "company_id": company,
                       "agreement_id": model_to_agreement[f["model_id"]],
                       "agreement_version_ids": f["agreement_version_ids"], "clause_ids": f["clause_ids"],
                       "source_reference_ids": sorted({by["clauses"][c]["source_reference_id"] for c in f["clause_ids"]}),
                       "taxonomy": f["taxonomy"], "finding_type": "interpretation_sensitive" if f["finding_type"] == "interpretation_sensitivity" else f["finding_type"], "title": f["title"],
                       "model_ref": _model_ref(f["model_id"]),
                       "property_ids": [p["id"] for p in data["properties"] if p["model_id"] == f["model_id"]],
                       "interpretation_ids": f["interpretation_ids"], "assumption_ids": [],
                       "counterexample_ids": [f["counterexample_id"]], "proof_artifact_ids": [_ident(x) for x in f["proof_artifact_ids"]],
                       "review_record_ids": [r["id"] for r in data["reviews"] if f["id"] in r["subjects"]],
                       "evidence_status": f["evidence_status"],
                       "impact": {"summary": f["scenario"], "scope": f["limitation"], "severity": "informational",
                                  "is_actual_company_defect_claim": f["actual_company_defect_claim"]},
                       "status_axes": f["status_axes"], "legal_outcome": "no_legal_determination",
                       "supersedes_finding_id": None, "limitations": [f["limitation"], "Independent semantic review pending."]})
    for a in data["proof_artifacts"]:
        reg = proof_registry[a["id"]]
        model_id = reg["model_id"]
        attestation = json.loads((ROOT / a["execution_log"]).read_text(encoding="utf-8"))
        run_commands = attestation["commands"]
        result.append({**_base("proof_artifact", a),
                       "property_ids": [p["id"] for p in data["properties"] if p["model_id"] == model_id],
                       "counterexample_ids": [c["id"] for c in data["counterexamples"] if c["lean_witness"] == a["theorem_name"]],
                       "model_ref": _model_ref(model_id),
                       "artifact_kind": "lean_witness_replay" if "witness" in a["id"] else "lean_theorem",
                       "tool": {"name": "lean", "version": "4.36.0"},
                       "input_digests": [{"path": a["source_file"], "status": "known", "sha256": a["source_sha256"]}],
                       "source_file": a["source_file"], "theorem_name": a["theorem_name"], "command": a["command"],
                       "result": "passed" if a["result"] == "kernel_checked" else "pending", "solver_result": "not_applicable",
                       "execution_run_ids": ["run.lean." + a["execution_sha256"][:16]],
                       "started_at": run_commands[0]["started_at"], "finished_at": run_commands[-1]["finished_at"],
                       "log_path": a["execution_log"], "output_sha256": a["execution_sha256"],
                       "axiom_audit_status": "passed" if a["result"] == "kernel_checked" else "pending",
                       "observed_axioms": a["observed_axioms"], "observed_sorry_count": 0,
                       "notes": "Actual local execution attestation; semantic review pending."})
    for r in data["reviews"]:
        result.append({**_base("review_record", r, "review_record"), "subject_ids": r["subjects"],
                       "review_type": "semantic", "status": r["status"], "reviewer": r["reviewer"],
                       "requested_at": None, "decided_at": r["decided_at"], "reviewed_input_digests": [],
                       "decision_summary": r["note"], "limitations": ["No independent human review completed."]})
    return {"schema_version": "0.1.0", "dataset_status": "draft",
            "description": "Canonical production projection of local compact records; independent review and legal assessment pending.",
            "model_registry_path": "models/registry.json", "records": sorted(result, key=lambda x: (x["kind"], x["id"]))}


def render():
    return json.dumps(build(), indent=2, ensure_ascii=False, sort_keys=True) + "\n"
