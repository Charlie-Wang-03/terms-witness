"""Combined public counts, with registry-only evidence kept separate."""
from . import china
from .validation import records
from .corpus import load_versions
from .canonical import build as build_canonical


def calculate(research=None):
    research = china.load() if research is None else research
    china.check_sources(research)
    clauses = records("clauses")
    findings = records("findings")
    registry = {
        "agreement_versions": len(load_versions()),
        "fragments": len(clauses),
        "cases": len(findings),
        "formal_declarations": len(records("proof_artifacts")),
    }
    platform = {
        "agreement_versions": len(research["source_versions"]),
        "fragments": len(research["passages"]),
        "cases": len(research["cases"]),
        "formal_declarations": sum(len(china.theorem_names(m)) for m in china.modules(research)),
    }
    totals = {key: registry[key] + platform[key] for key in registry}
    return {
        "scope": "Selected US and mainland China excerpts and cases. No whole-agreement percentage.",
        "by_collection": {"registry": registry, "china_research": platform},
        "agreement_versions": totals["agreement_versions"],
        "fragments": {"declared": totals["fragments"], "source_located": totals["fragments"]},
        "cases": totals["cases"], "formal_declarations": totals["formal_declarations"],
        "registry_details": {
            "canonical_records": len(build_canonical()["records"]),
            "structured": len(clauses),
            "candidate_interpretation": sum(bool(x.get("paraphrase")) for x in clauses),
            "modeled": sum(x["modeled"] for x in clauses),
            "independently_reviewed": sum(x["independent_review"] == "completed" for x in clauses),
            "lean_sat_witnesses": len(records("counterexamples")),
            "independent_semantic_reviews": sum(r["status"] == "approved" for r in records("reviews")),
        },
        "approved_public_findings": sum(f["status_axes"]["publication"] in ("approved", "published")
                                        and f["actual_company_defect_claim"] for f in findings),
    }
