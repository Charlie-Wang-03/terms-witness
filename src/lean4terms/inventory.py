"""Versioned, lossless structural inventory. Evidence links do not certify semantics."""
from collections import Counter, defaultdict
import json
import re

from . import china, history, studies
from .corpus import ROOT, digest, load_versions, rule_source
from .partition import ranges, local_text
from .studies import load, require

HOME = ROOT / "research/inventory"
ARCHIVE = "MSA25"
PILOTS = ("B", "D")
LAYOUT = {"heading", "title", "chrome", "contents", "separator", "date", "appendix"}
KINDS = LAYOUT | {"paragraph", "number", "item", "cell", "row"}


def editions():
    versions = {v["id"]: v for v in load_versions() + china.load()["source_versions"] + studies.EXTRA}
    docs = {row["alias"]: (path, versions[row["version_id"]])
            for path, row in studies.CATALOG.items()}
    prior, current, _ = history.documents(history.PAIR)
    family, = [path.rsplit("/", 1)[0] for path, v in docs.values() if v["id"] == current["id"]]
    require(ARCHIVE not in docs and prior["id"] not in versions, "Duplicate historical edition")
    docs[ARCHIVE] = (family + "/" + studies.edition(prior), prior)
    return docs


def evidence(docs):
    """Use the original ranges, including earlier proof groups and historical context."""
    by_id = {v["id"]: k for k, (_, v) in docs.items()}
    spans = defaultdict(list)

    def add(k, name, item, sha="span_sha256"):
        spans[k].append((name, item["start"], item["end"], item[sha]))

    for rid, rule in studies.RULES.items():
        add(rule_source(rid), rid, rule)
    for p in sorted((ROOT / "data/sources").glob("*.json")):
        row = load(p)
        add(by_id[row["agreement_version_id"]], row["id"], row["locator"])
    for row in china.load()["passages"]:
        add(by_id[row["source_version_id"]], row["id"], row, "excerpt_sha256")
    for rid, item in history.PAIR["prior_ranges"].items():
        add(ARCHIVE, "prior." + rid, item)
    for key, pair in history.PAIR["context"].items():
        for k, item in zip((ARCHIVE, by_id[history.PAIR["current"]]), pair, strict=True):
            add(k, "context." + key, item)
    require(set(spans) <= set(docs), "Unmapped evidence")
    return spans


def associations():
    """Track the scope of a cross-reference, never assign a theorem to an entire paragraph."""
    links = defaultdict(lambda: defaultdict(set))
    for k, v in studies.INTERPRETATIONS.items():
        for n in v["norms"]:
            links[studies.NORMS[n]["id"]]["interpretations"].add(k)
    for k, v in studies.ANALYSES.items():
        for n in studies.references(v):
            links[studies.NORMS[n]["id"]]["analyses"].add(k)
    for k, v in studies.MODELS.items():
        for reading in v["interpretations"]:
            for n in studies.INTERPRETATIONS[reading]["norms"]:
                entry = links[studies.NORMS[n]["id"]]
                entry["models"].add(k)
                entry["modules"].add(v["module"])
                entry["declarations"].update(v["module"] + "." + t for t in v["theorems"])
    original = {v["id"]: v for p in (ROOT / "data/clauses").glob("*.json") if (v := load(p))}
    proofs = load(ROOT / "proofs/registry.json")["declarations"]
    for path in (ROOT / "data/findings").glob("*.json"):
        finding = load(path)
        for cid in finding["clause_ids"]:
            row = original[cid]
            entry = links[row["source_reference_id"]]
            entry["registry"].add(cid)
            if row["modeled"]:
                entry["registry_models"].add(finding["model_id"])
                entry["registry_declarations"].update(
                    d["name"] for d in proofs if d["model_id"] == finding["model_id"])
    for case in china.load()["cases"]:
        for rid in case["passage_ids"]:
            links[rid]["china_cases"].add(case["id"])
            links[rid]["china_queries"].update(case["query_ids"])
            links[rid]["china_files"].add(china.MODULES[case["lean_module"]])
    for name, replay in history.PAIR["replay"].items():
        for rid in (replay["rule"], "prior." + replay["rule"]):
            links[rid]["historical_comparison"].add(name)
            links[rid]["replay_checks"].update(replay["checks"])
    return {rid: {name: sorted(values) for name, values in item.items()} for rid, item in links.items()}


def binding(profile, rows, spans):
    # Public-only verification can detect stale pairings, but cannot authenticate source bytes.
    return digest(json.dumps([profile, rows, sorted(spans)], sort_keys=True).encode())


def outline(k, version, profile, spans):
    text, marks = local_text(version, k == ARCHIVE)
    rows = [list(r) for r in ranges(k, text, marks, profile)]
    return {"version": version["id"], "text_sha256": digest(text.encode()),
            "length": len(text), "binding": binding(profile, rows, spans), "rows": rows}, text


def serialize(doc):
    meta = {key: value for key, value in doc.items() if key != "rows"}
    lines = [json.dumps(row, ensure_ascii=False) for row in doc["rows"]]
    return json.dumps(meta, indent=2)[:-2] + ',\n  "rows": [\n    ' + ',\n    '.join(lines) + '\n  ]\n}\n'


def validate(doc, v, profile, spans, text=None):
    vid = v["id"]
    require(doc["version"] == vid and doc["text_sha256"] == v["normalized_sha256"], vid + " identity")
    length = doc["length"]
    require(0 < length <= v["normalized_bytes"] and doc["rows"], vid + " length")
    if text is not None:
        require(len(text) == length and digest(text.encode()) == doc["text_sha256"], vid + " source")
    body = profile["body"]
    if body == "volcengine":
        alias, = [k for k, vid_ in studies.SOURCES.items() if vid_ == vid]
        section = load(ROOT / "research/studies/volcengine/sections.json")[alias]
        body = [section["start"], section["end"]]
    lo, hi = body
    toc, stop = profile.get("contents", (hi, hi))
    require(0 <= lo < hi <= length and lo <= toc <= stop <= hi, vid + " profile")
    prev, starts = 0, set()
    for i, j, kind, token, depth, h in doc["rows"]:
        require(i == prev and i < j <= length, vid + " gap or overlap at " + str(i))
        require(kind in KINDS and type(depth) is int and depth >= 0 and
                re.fullmatch(r"[0-9a-zA-Z.()、一二三四五六七八九十百零〇第条节章部分①-⑳]{0,32}", token)
                and re.fullmatch("[0-9a-f]{64}", h), vid + " invalid row at " + str(i))
        require((kind == "chrome") == (j <= lo or i >= hi), vid + " body")
        if toc <= i < stop:
            require(kind == "contents", vid + " contents")
        if i in profile.get("heads", []):
            require(kind == "heading", vid + " heading")
        if i in profile.get("titles", []):
            require(kind == "title", vid + " title")
        if text is not None:
            require(digest(text[i:j].encode()) == h, vid + " changed range " + str(i))
        starts.add(i)
        prev = j
    required = {lo, hi, toc, stop}
    for name in ("heads", "titles", "split"):
        required.update(profile.get(name, []))
    require({int(i) for i in profile.get("review", {})} <= starts, vid + " review location")
    require(prev == length and required <= starts | {length}, vid + " incomplete")
    require(doc["binding"] == binding(profile, doc["rows"], spans), vid + " stale mapping")
    for rid, start, end, sha in spans:
        require(0 <= start < end <= length, vid + " " + rid)
        if text is not None:
            require(digest(text[start:end].encode()) == sha, vid + " " + rid)
        require(any(i < end and start < j and kind not in ("chrome", "contents", "separator")
                    for i, j, kind, *_ in doc["rows"]), vid + " outside body " + rid)


def check_reading(k, rows, notes):
    require(set(notes) == {str(r[0]) for r in rows}, k + " notes")
    for i, j, kind, token, depth, h in rows:
        prefix, role, scope, topic, question, next_docs = notes[str(i)]
        require(prefix == h[:16] and role and topic and (question or kind in LAYOUT) and scope in
                {"structure", "personal_candidate", "organization", "minor_or_guardian", "mixed"}
                and all("@" not in ref or ref.rsplit("@", 1)[1] in studies.SOURCES for ref in next_docs),
                f"{k} stale reading at {i}")
    if k not in PILOTS:
        return
    # Independent manual collation of the main sections and nested subitems.
    chapters = [int(r[3].rstrip(".、")) for r in rows if r[2] == "heading" and r[3]]
    require(chapters == list(range(1, (14 if k == "B" else 16) + 1)), k + " chapter sequence")
    counts = ([0, 13, 2, 0, 4, 4, 4, 2, 7, 3, 7, 5, 0, 6] if k == "B" else
              [5, 5, 12, 7, 4, 2, 4, 6, 2, 7, 0, 5, 6, 8, 2, 4])
    nested = {"2.2": 3, "5.1": 7, "5.2": 2, "11.1": 4, "12.4": 2} if k == "B" else {}
    sequence = []
    for chapter, count in enumerate(counts, 1):
        for n in range(1, count + 1):
            prefix = f"{chapter}.{n}"
            sequence.append(prefix)
            sequence.extend(f"{prefix}.{j+1}" for j in range(nested.get(prefix, 0)))
    require([r[3] for r in rows if r[2] == "number"] == sequence, k + " numbered paragraphs")
    roman = [r[3] for r in rows if r[2] == "item" and not r[3].startswith("(")]
    require(roman == (["i.", "ii.", "iii."] if k == "B" else []), k + " roman series")
    items = [r[3] for r in rows if r[3].startswith("(")]
    groups = [12, 23, 4, 5, 5] if k == "B" else [12, 11, 3, 11, 9, 5, 2, 4, 3]
    require(items == [f"({i})" for n in groups for i in range(1, n + 1)], k + " item sequence")


def load_all(full=False, regenerate=False):
    docs = editions()
    profiles = load(HOME / "profiles.json")
    require(docs.keys() == profiles.keys(), "Inventory edition profiles")
    spans = evidence(docs)
    readings = set(PILOTS).union(load(HOME / "agreements.json"))
    result, pending = {}, {}
    for k, (path, v) in docs.items():
        folder = ROOT / "corpus" / path
        file = folder / "outline.json"
        text = None
        if full or regenerate:
            expected, text = outline(k, v, profiles[k], spans[k])
        if regenerate:
            doc = expected
            pending[file] = serialize(doc)
        else:
            doc = load(file)
            if full:
                require(doc == expected, k + " extraction or outline drift")
        validate(doc, v, profiles[k], spans[k], text)
        notes = load(folder / "reading.json") if k in readings else {}
        if k in readings:
            check_reading(k, doc["rows"], notes)
        result[k] = (doc, notes, spans[k], text)
    for file, content in pending.items():
        file.parent.mkdir(exist_ok=True, parents=True)
        file.write_text(content, encoding="utf-8", newline="\n")
    files = {p.parent.relative_to(ROOT / "corpus").as_posix()
             for p in (ROOT / "corpus").rglob("outline.json")}
    require(files == {path for path, _ in docs.values()}, "Missing or unregistered outline")
    return result


def entries(record, links):
    doc, notes, spans, _ = record
    k = next((x for x, v in studies.SOURCES.items() if v == doc["version"]), ARCHIVE)
    review = load(HOME / "profiles.json")[k].get("review", {})
    section = base = sub = ""
    section_start = None
    used = set()
    appendix = False
    expanded = notes and k not in PILOTS
    for i, j, kind, token, depth, h in doc["rows"]:
        label = token.rstrip(".、")
        if expanded and kind == "appendix":
            appendix = True
        if kind in {"heading", "appendix"}:
            section, section_start, base, sub = label, i, "", ""
        elif kind == "number":
            base, sub = label, ""
        elif kind == "item" and label:
            if expanded:
                parent = base or section
                if re.fullmatch(r"\(\d+\)", label):
                    sub = label
                    label = parent + label
                else:
                    label = parent + sub + ("." if parent or sub else "") + label
            elif notes and label in ("i", "ii", "iii"):
                label = sub + "." + label
            else:
                sub = label
            if not expanded and base and label.startswith("("):
                label = base + label
        elif kind == "paragraph" and base and notes:
            label = base + "@" + str(i)
        elif expanded and kind in {"row", "cell"} and base:
            label = base + "@" + str(i)
        if expanded and kind not in LAYOUT and label:
            if appendix:
                label = "附录" + label
            if label in used:
                label += "@" + str(i)
            used.add(label)
        item = dict(start=i, end=j, kind=kind, token=token, depth=depth, sha256=h,
                    section_start=section_start, section=section, locator=label or f"@{i}")
        if str(i) in review:
            item["review"] = review[str(i)]
        if notes:
            _, role, scope, topic, question, refs = notes[str(i)]
            item["reading"] = dict(role=role, scope=scope, topic=topic, question=question, references=refs)
        hits = []
        for rid, left, right, sha in spans:
            a, b = max(i, left), min(j, right)
            if a >= b:
                continue
            overlap = "layout" if kind in LAYOUT else ("whole" if (i, j) == (a, b) else "partial")
            hits.append(dict(id=rid, start=a, end=b, overlap=overlap, source_start=left,
                             source_end=right, source_sha256=sha, related=links.get(rid, {})))
        item["hits"] = hits
        flags = ["reading_draft" if notes else "structure_only"]
        if kind in LAYOUT:
            flags.append("layout")
        elif not hits:
            flags.append("unselected")
        else:
            flags.append("selected")
            if any(set(x["related"]) & {"models", "registry_models", "china_cases"} for x in hits):
                flags.append("related_model_pending")
        if notes and refs:
            flags.append("external_dependency")
        item["flags"] = flags
        yield item


def summary(rec, rows):
    doc, notes, spans, _ = rec
    counts = Counter(f for row in rows for f in row["flags"])
    content = [r for r in rows if "layout" not in r["flags"]]
    largest = max(content, key=lambda r: r["end"] - r["start"])
    counts_by_span = Counter(h["id"] for row in content for h in row["hits"])
    return dict(characters=doc["length"], units=len(rows), body=len(content),
                selected=counts["selected"], unselected=counts["unselected"],
                related_model_pending=counts["related_model_pending"], notes=len(notes),
                sources=len(spans), multi_unit_sources=sum(v > 1 for v in counts_by_span.values()),
                layout_hits=sum(len(r["hits"]) for r in rows if "layout" in r["flags"]),
                longest=[largest["start"], largest["end"]])


def index(records):
    links = associations()
    docs = editions()
    catalog = {}
    for k, rec in records.items():
        path, v = docs[k]
        units = list(entries(rec, links))
        spans = rec[2]
        require(len({s[0] for s in spans}) == len(spans), k + " duplicate source")
        for rid, start, end, _ in spans:
            clips = [(h["start"], h["end"]) for row in units for h in row["hits"] if h["id"] == rid]
            require(clips and clips[0][0] == start and clips[-1][1] == end and
                    all(a[1] == b[0] for a, b in zip(clips, clips[1:])), k + " incomplete link " + rid)
        catalog[k] = dict(path=path, version=v["id"], counts=summary(rec, units))
    return catalog


def totals(catalog):
    fields = ("characters", "units", "body", "selected", "unselected", "related_model_pending",
              "notes", "sources", "multi_unit_sources", "layout_hits")
    return dict(versions=len(catalog), **{f: sum(c["counts"][f] for c in catalog.values()) for f in fields})


def audit(full=False):
    return totals(index(load_all(full=full)))


def query(args):
    if args.markdown:
        require(not (args.reference or args.clause or args.unselected or args.reader or args.check),
                "--markdown produces the complete metadata report")
    records = load_all(full=args.full_source or args.reader, regenerate=args.regenerate)
    catalog = index(records)
    if args.markdown:
        from .inventory_reader import markdown
        return markdown(records, catalog)
    result = dict(totals=totals(catalog))
    if args.reader:
        from .inventory_reader import build
        result["local_reader"] = str(build(records, catalog))
    ref = args.reference
    if not ref:
        require(not args.clause and not args.unselected, "Specify an edition")
        return result if args.check else {**result, "editions": catalog}
    matches = [k for k, c in catalog.items() if ref in (k, c["path"], c["version"]) or
               any(s[0] == ref for s in records[k][2])]
    require(len(matches) == 1, "Unknown or ambiguous edition or source: " + ref)
    k, = matches
    units = list(entries(records[k], associations()))
    if ref not in (k, catalog[k]["path"], catalog[k]["version"]):
        units = [r for r in units if any(x["id"] == ref for x in r["hits"])]
    if args.clause:
        target = args.clause
        units = [r for r in units if r["locator"] == target or f'@{r["start"]}' == target or r["locator"].startswith((target + "(", target + "@", target + "."))]
        require(units, "No matching locator: " + target)
    if args.unselected:
        units = [r for r in units if "unselected" in r["flags"]]
    return {**result, "edition": catalog[k], "units": units}
