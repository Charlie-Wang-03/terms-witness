"""Deterministic local review report and JSON index."""
import json
from . import china
from .corpus import ROOT, digest, load_versions
from .coverage import calculate
from .validation import records, validate


def outputs():
    validate()
    research = china.load()
    coverage = calculate(research)
    versions = load_versions() + research["source_versions"]
    notes = json.loads((ROOT / "web/china_research.json").read_text(encoding="utf-8"))["en"]["cases"]
    findings = records("findings")
    lines = ["# TermsWitness local implementation report", "",
             "This local draft covers selected US and mainland China consumer terms. Each case retains its own scope and review status.", "",
             "## Counts", "", "```json", json.dumps(coverage, indent=2, ensure_ascii=False), "```", "",
             "## Source versions", ""]
    for v in versions:
        lines += [f"- {v['id']}: {v['official_url']}; observed {v['observed_at']}; raw SHA-256 `{v['raw_sha256']}`; extracted text SHA-256 `{v['normalized_sha256']}`; published {v['published_on']}; effective {v['effective_on']}; updated {v['last_updated_on']}."]
    lines += ["", "## Registry observations", ""]
    for f in findings:
        lines += [f"### {f['title']}", "", f["scenario"], "", "Assumptions:", ""]
        lines += ["- " + a for a in f["assumptions"]]
        lines += ["", f"Limit: {f['limitation']}", f"Proof/semantic/legal/publication: {f['status_axes']}",
                  f"Evidence fingerprint: `{f['dependency_sha256']}`", "",
                  "Reproduce: `uv run tw search --all --check` and `uv run tw verify --all`.", ""]
    lines += ["## Mainland China research drafts", ""]
    drafts = []
    for case in research["cases"]:
        note = notes[case["id"]]
        drafts.append({**case, "title": note["title"], "publication": "draft"})
        lines += [f"### {note['title']}", "", note["model"], "", note["open"], "",
                  f"Source `{case['source_version_id']}` · [Lean model](../research/china-platforms/{case['lean_module']}.lean)", ""]
    lines += ["## Verification scope", "",
              "The public check covers both collections. Complete source verification requires the local captures for each collection. Independent semantic review, legal assessment and approval of company findings remain separate.", ""]
    report = "\n".join(lines)
    index = json.dumps({"coverage": coverage, "versions": versions, "china_research": drafts,
                        "observations": [{k: f[k] for k in ("id", "title", "finding_type", "status_axes", "dependency_sha256")} for f in findings]}, indent=2, ensure_ascii=False) + "\n"
    return {"reports/implementation.md": report, "reports/index.json": index}


def build(check=False):
    rendered = outputs()
    for name, content in rendered.items():
        path = ROOT / name
        if check:
            if not path.exists() or path.read_text(encoding="utf-8") != content:
                raise ValueError("report baseline missing or differs: " + name)
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content, encoding="utf-8", newline="\n")
    return {"status": "passed", "check": check, "files": {name: digest(value.encode("utf-8")) for name, value in rendered.items()}}
