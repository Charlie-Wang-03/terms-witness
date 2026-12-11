"""Counts derived from source and observation records, within declared scope."""
from .validation import records
from .corpus import load_versions
from .canonical import build as build_canonical


def calculate():
    clauses = records("clauses")
    findings = records("findings")
    proofs = records("proof_artifacts")
    reviews = records("reviews")
    return {
        "scope": "15 selected semantic fragments from three US English documents; no whole-agreement percentage",
        "agreement_versions": len(load_versions()),
        "canonical_records": len(build_canonical()["records"]),
        "fragments": {"declared": len(clauses), "source_located": len(clauses), "structured": len(clauses),
                      "candidate_interpretation": sum(bool(x.get("paraphrase")) for x in clauses),
                      "modeled": sum(x["modeled"] for x in clauses),
                      "independently_reviewed": sum(x["independent_review"] == "completed" for x in clauses)},
        "cases": len(findings), "formal_declarations": len(proofs),
        "lean_sat_witnesses": len(records("counterexamples")),
        "independent_semantic_reviews": sum(r["status"] == "approved" for r in reviews),
        "approved_public_findings": sum(f["status_axes"]["publication"] in ("approved", "published") and f["actual_company_defect_claim"] for f in findings),
    }
