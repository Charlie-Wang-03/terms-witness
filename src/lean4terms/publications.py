"""Explicit selections for the bilingual reader. Research need not have a page."""
from . import studies
from .corpus import ROOT

STUDY = ROOT / "research/publications"
INDEX = studies.load(STUDY / "index.json")


def project(qid, entry):
    key = entry["analysis"]
    a = studies.ANALYSES[key]
    interpretations = [studies.INTERPRETATIONS[k] for k in a["interpretations"]]
    q = dict(id=qid, question=entry["question"], assessment=a["assessment"],
             follow_up=a["follow_up"], analysis="\n".join(i["reading"] for i in interpretations),
             rules=[studies.NORMS[n]["id"] for n in studies.references(a)])
    if a["models"]:
        chosen = entry.get("model", a["models"][0])
        if chosen not in a["models"] or (len(a["models"]) > 1 and "model" not in entry):
            raise ValueError("Select a model for " + qid)
        model = studies.MODELS[chosen]
        q.update(model=chosen.split("/")[-1], theorems=model["theorems"])
        if "rewrite_checks" in model:
            q["rewrite_checks"] = model["rewrite_checks"]
    extra = [s for i in interpretations for s in i.get("supplements", [])]
    if extra:
        q["supplements"] = extra
    if not q["question"].strip():
        raise ValueError("Empty title " + qid)
    return q


QUESTIONS = {qid: project(qid, e) for qid, e in INDEX.items()}
LEAN = {}
for qid, entry in INDEX.items():
    if "model" in QUESTIONS[qid]:
        analysis = studies.ANALYSES[entry["analysis"]]
        model_id = entry.get("model", analysis["models"][0])
        LEAN[qid] = studies.model_text(model_id)
