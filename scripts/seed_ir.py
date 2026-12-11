"""Historical bootstrap for bounded typed IR records; overwrites on explicit request."""
import argparse
import json
from termswitness.corpus import ROOT, load_versions


def put(directory, name, record):
    path = ROOT / "data" / directory / (name + ".json")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(record, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")


def field(name, sort, unit=None):
    return {"op": "field", "name": name, "sort": sort, "unit": unit}


def integer(value, unit):
    return {"op": "int", "value": value, "unit": unit}


def main(*, replace_reviewed_data=False):
    if not replace_reviewed_data:
        raise SystemExit("historical bootstrap: pass --replace-reviewed-data to rewrite IR records")
    versions = {v["agreement_id"]: v["id"] for v in load_versions()}
    for name, domain in (("apple", "apple.com"), ("microsoft", "microsoft.com")):
        put("companies", name, {"kind": "company", "id": "company." + name, "name": name.title(), "official_domain": domain})
    for name, company, role in (("apple-media-us", "apple", "primary_agreement"), ("microsoft-msa-us", "microsoft", "primary_agreement"), ("microsoft-activity-policy", "microsoft", "referenced_policy")):
        put("agreements", name, {"kind": "agreement", "id": name, "company_id": "company." + company,
                                  "country_version": "US", "language": "en", "source_role": role,
                                  "current_version_id": versions[name], "user_type": "adult_personal_consumer"})
    put("jurisdictions", "us-document-locale", {"kind": "jurisdiction", "id": "jurisdiction.us.document_locale",
                                                  "country_code": "US", "scope_kind": "document_locale",
                                                  "legal_system": "unspecified", "state_law": "not_assessed"})
    conditions = [
        ("trial.deadline", "apple.trial.deadline", {"op": "le", "left": {"op": "add", "left": field("cancel_second", "int", "seconds"), "right": integer(86400, "seconds")}, "right": field("trial_end_second", "int", "seconds")}, ["source.apple.free_trial.cutoff"]),
        ("trial.domain", "apple.trial.deadline", {"op": "and", "args": [{"op": "le", "left": integer(0, "seconds"), "right": field("cancel_second", "int", "seconds")}, {"op": "le", "left": field("cancel_second", "int", "seconds"), "right": field("trial_end_second", "int", "seconds")}]}, []),
        ("activity.trigger", "microsoft.activity", {"op": "and", "args": [field("pastTwoYears", "bool"), {"op": "not", "arg": field("activeSubscription", "bool")}, {"op": "not", "arg": field("otherException", "bool")}]}, ["source.msa.activity.base", "source.activity.exception.subscription"]),
        ("activity.domain", "microsoft.activity", {"op": "bool", "value": True}, []),
        ("closure.domain", "microsoft.closure", {"op": "and", "args": [{"op": "or", "args": [{"op": "eq", "left": field("window", "int", "days"), "right": integer(30, "days")}, {"op": "eq", "left": field("window", "int", "days"), "right": integer(60, "days")}]}, {"op": "le", "left": integer(0, "days"), "right": field("elapsed", "int", "days")}]}, ["source.msa.closure.choice"]),
    ]
    for name, model, ast, source_ids in conditions:
        put("conditions", name, {"kind": "condition", "id": "condition." + name,
                                 "model_id": model, "result_sort": "bool", "value": ast,
                                 "source_reference_ids": source_ids})
    exceptions = [
        ("subscription", "microsoft.activity", "norm.microsoft.inactivity", field("activeSubscription", "bool"), ["source.activity.exception.subscription"], "source_exception"),
        ("other_activity", "microsoft.activity", "norm.microsoft.inactivity", field("otherException", "bool"), ["source.activity.exception.purchase", "source.activity.exception.legal"], "aggregated_reviewed_exceptions"),
        ("third_party_billing", "apple.trial.deadline", "norm.apple.trial_timing", field("third_party_billing", "bool"), [], "scope_exclusion"),
    ]
    for name, model, norm, guard, sources, basis in exceptions:
        put("exceptions", name, {"kind": "exception", "id": "exception." + name, "model_id": model,
                                  "applies_to_norm_ids": [norm], "guard": guard, "effect": "disable_rule",
                                  "basis": basis, "source_reference_ids": sources})
    norms = [
        ("apple.trial_timing", "apple.trial.deadline", "timing_condition", "timing_criterion", "consumer", "cancel_free_trial", "condition.trial.deadline", ["exception.third_party_billing"], ["clause.apple.free_trial.cutoff"]),
        ("microsoft.inactivity", "microsoft.activity", "power", "normative_position", "microsoft", "close_for_inactivity", "condition.activity.trigger", ["exception.subscription", "exception.other_activity"], ["clause.msa.activity.base", "clause.activity.exception.subscription"]),
        ("microsoft.close_request", "microsoft.closure", "power", "normative_position", "consumer", "request_account_closure", "condition.closure.domain", [], ["clause.msa.closure.request", "clause.msa.closure.choice"]),
    ]
    for name, model, modality, nature, holder, action, guard, exception_ids, clause_ids in norms:
        put("norms", name, {"kind": "norm", "id": "norm." + name, "model_id": model,
                            "modality": modality, "definition_nature": nature, "holder_role": holder,
                            "action_id": action, "guard_condition_id": guard, "exception_ids": exception_ids,
                            "clause_ids": clause_ids, "overrides_norm_ids": [], "priority_basis": "none",
                            "status": "candidate_unreviewed", "scope": "US adult personal consumer; case-limited"})
    props = [
        ("trial.boundary", "apple.trial.deadline", "interpretation.apple.inclusive", "A_boundary", "TermsWitness.Trial.exact_boundary", "synthetic_mutation_negative_control"),
        ("activity.subscription", "microsoft.activity", "interpretation.microsoft.activity", "B_omitted_exception", "TermsWitness.Activity.subscription_protection", "exception_priority"),
        ("closure.endpoint", "microsoft.closure", "interpretation.microsoft.closure.exclusive", "C_endpoint", "TermsWitness.Closure.endpoint_sensitive", "interpretation_comparison"),
    ]
    for name, model, interpretation, query, theorem, family in props:
        put("properties", name, {"kind": "verification_property", "id": "property." + name,
                                 "model_id": model, "interpretation_id": interpretation,
                                 "query_id": query, "theorem_name": theorem, "property_family": family,
                                 "origin": "model_or_external_audit", "status": "kernel_checked_model_only"})
    registry = ROOT / "models/registry.json"
    data = json.loads(registry.read_text(encoding="utf-8"))
    signatures = {
        "apple.trial.deadline": {"cancel_second": {"sort": "int", "unit": "seconds"}, "trial_end_second": {"sort": "int", "unit": "seconds"}, "third_party_billing": {"sort": "bool", "unit": None}},
        "microsoft.activity": {"pastTwoYears": {"sort": "bool", "unit": None}, "activeSubscription": {"sort": "bool", "unit": None}, "otherException": {"sort": "bool", "unit": None}},
        "microsoft.closure": {"elapsed": {"sort": "int", "unit": "days"}, "window": {"sort": "int", "unit": "days"}, "login": {"sort": "bool", "unit": None}, "request_id": {"sort": "int", "unit": None}},
    }
    domains = {"apple.trial.deadline": "condition.trial.domain", "microsoft.activity": "condition.activity.domain", "microsoft.closure": "condition.closure.domain"}
    for model in data["models"]:
        model["input_signature"] = signatures[model["id"]]
        model["domain_condition_id"] = domains[model["id"]]
        model["smt_adapter_id"] = {"apple.trial.deadline": "A", "microsoft.activity": "B", "microsoft.closure": "C"}[model["id"]]
    registry.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8", newline="\n")
    print("2 companies, 3 agreements, 5 conditions, 3 norms, 3 exceptions, 3 properties")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--replace-reviewed-data", action="store_true")
    main(replace_reviewed_data=parser.parse_args().replace_reviewed_data)
