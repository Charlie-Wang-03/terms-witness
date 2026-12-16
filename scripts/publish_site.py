"""Build the Pages edition and check its README projection, outside the frozen packages."""
import argparse
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT), str(ROOT / "src"), str(ROOT / "scripts")]
from lean4terms import reading, site, studies
from lean4terms.studies import require
from research.repair import verify
import research_pages
from scripts import journal, trace_reports

START = "<!-- research:begin -->"
END = "<!-- research:end -->"


def catalog():
    entries = studies.load(ROOT / "web/research.json")
    seen = set()
    for row in entries:
        key = row["id"]
        require(re.fullmatch(r"[a-z][a-z0-9-]*", key) and key not in seen, "Study " + key)
        seen.add(key)
        for field in ("file", "proof"):
            path = row[field]
            require(re.fullmatch(r"(research|Lean4Terms)/[\w/-]+\.(md|json|lean|py)", path)
                    and (ROOT / path).is_file(), "Missing reference " + path)
        for lang in site.LOCALES:
            for field in ("title", "summary", "tag", "claim", "control", "review"):
                require(row[lang][field].strip(), key + " missing " + field)
        require(row["products"] and set(row["products"]) <= research_pages.PRODUCTS.keys(),
                "Unmapped product " + key)
    require("repair" in seen and len({r["file"] for r in entries}) == len(entries), "Study identity")
    return entries


# Editorial choices only. All titles, routes, counts and proof text come from the research.
FEATURED = {"overview": "bytedance", "focus": "baidu-netdisk", "topic": "notice-opportunity"}
READMES = {"zh-CN": "README.md", "en": "README_EN.md"}


def overview(books, graph, counts, locale):
    chinese = locale == "zh-CN"

    def pick(en, cn):
        return cn if chinese else en

    def url(path):
        return site.SITE_URL + site.route(locale, path)

    claim = "ticket-refund/order"
    theorem = "Ticket.missingOrder"
    require(theorem in graph["findings"][claim]["proofs"],
            "Check the README example against the cited proofs")
    proof = graph["proofs"][theorem]
    module = proof["module"]
    source = (ROOT / module).read_text(encoding="utf-8")
    declaration = "theorem " + theorem.split(".")[-1] + " "
    blocks = re.findall("^" + re.escape(declaration) + r".*(?:\n[ \t]+.+)*", source, re.M)
    require(len(blocks) == 1 and " := by" in blocks[0], "Check README proof excerpt")
    caption = pick("Lean proof", "展开证明")
    report = url(books[claim.split("/")[0]]["path"])
    lines = [START, f"<details><summary>{caption} · <code>{theorem}</code></summary>", "",
             "```lean", blocks[0].strip(), "```", "",
             f"[{pick('Model and proof', '模型与证明')}]({module}) · "
             f"[{pick('Clause references', '条款依据')}]({proof['registry']})",
             "", "</details>", "",
             f"[{pick('Read the ticket study summary', '阅读退票案完整研究与修订验证')}]({report}) →", ""]
    if chinese:
        # Preserve the former English homepage's section link.
        lines.extend(['<a name="selected-research"></a>', ""])
    lines.extend(["## " + pick("Selected research", "研究概览与代表作"), ""])
    reports = sum(b["form"] != "index" for b in books.values())
    rows = [
        (pick("Catalog editions", "主目录协议版本"), counts["catalog"], "research/studies/catalog.json"),
        (pick("Standalone models", "独立协议模型"), counts["objects"], "research/inventory/agreements.json"),
        (pick("Rules in cross-agreement studies", "组合研究登记规则"), len(studies.RULES), "research/studies/README.md"),
        (pick("Theorems cited by reports", "报告引用定理"), len(graph["proofs"]), "research/reports/README.md"),
        (pick("Current reports", "现行研究报告"), reports, url("discoveries.html")),
        (pick("Report claims", "报告论点"), len(graph["findings"]), "research/reports/"),
    ]
    lines.extend([pick("| Research record | Count |", "| 研究记录 | 数量 |"), "| --- | ---: |"])
    lines.extend(f"| [{label}]({target}) | **{count}** |" for label, count, target in rows)
    lines.extend(["", pick("A model may cover only part of an agreement. We count each cited theorem once "
                           "and exclude indexes from the report count.",
                           "收录版本不代表已建模全文。多篇报告引用同一定理只计一次，证据索引不计入报告数。"), ""])
    for form, key in FEATURED.items():
        require(key in books and books[key]["form"] == form, "Check README selection for " + form)
        book = books[key]
        kind = book["kind" if chinese else "type"]
        if form == "topic" and chinese:
            kind = "跨企业专题报告"
        title = book["name" if chinese else "title"].replace("[", "\\[").replace("]", "\\]")
        context = "" if chinese or form == "overview" else f" ({book['service']})"
        lines.append(f"- **{kind}** · [{title}]({url(book['path'])}){context}")
    # Preserve links to earlier worked examples.
    assets = pick("Jianying · Does a commercial sticker licence cover paid use of the membership?",
                  "剪映 · 素材可商用，能否用个人会员接广告单？")
    lines.extend(["", '<a name="commercial-use"></a>',
                  '<a name="素材标着可商用我能用剪映会员接这笔-10-万元的广告单吗"></a>' if chinese else
                  '<a name="can-i-use-my-jianying-membership-for-a-100000-ad-if-the-sticker-says-commercial-use"></a>',
                  "", f"[{assets}]({url(books['commercial-assets']['path'])}) · "
                  f"[{pick('Lean proof', 'Lean 证明')}](research/articles/commercial-assets/Priority.lean)"])
    lines.extend(["", '<a name="can-two-zeroes-prove-that-every-charge-has-been-billed"></a>'])
    if chinese:
        lines.append('<a name="余额和欠费都是零能证明账单已经出齐吗"></a>')
    billing = pick("Volcengine · Can two zeroes prove that every charge has been billed?",
                   "火山引擎 · 余额和欠费都是零，能证明账单已经出齐吗？")
    lines.extend(["", f"{pick('Further reading', '延伸阅读')} · [{billing}]({url(books['account-cutoff']['path'])})",
                  "", f"[{pick('Browse all reports', '查看全部报告')}]({url('discoveries.html')}) · "
                  + pick("English summaries and Chinese manuscripts", "按企业与专题检索"),
                  END])
    return "\n".join(lines)


def update_readme(path, block, sync):
    text = path.read_text(encoding="utf-8")
    require(text.count(START) == text.count(END) == 1 and text.index(START) < text.index(END),
            "Missing README boundaries in " + path.name)
    new = text[:text.index(START)] + block + text[text.index(END) + len(END):]
    if sync and text != new:
        path.write_text(new, encoding="utf-8", newline="\n")
    require(sync or text == new, "README drift in " + path.name +
            ". Run uv run python scripts/publish_site.py --sync-docs")


def update_readmes(counts, sync):
    books = journal.load()
    graph = trace_reports.resolve(books)
    for locale, name in READMES.items():
        update_readme(ROOT / name, overview(books, graph, counts, locale), sync)


def metrics():
    return dict(catalog=len(studies.CATALOG), objects=len(studies.load(ROOT / "research/inventory/agreements.json")),
                topics=len(reading.REPORTS), reader=len(set(reading.DATA["version_ids"].values())),
                notes=len(reading.RULES), questions=len(reading.QUESTIONS),
                modeled=sum("model" in q for q in reading.QUESTIONS.values()))


def publish(pages, target, check):
    site.validate_links(pages)
    require(not target.is_symlink(), "Invalid output root")
    for name, body in pages.items():
        path = target / name
        require(re.fullmatch(r"[\w/-]+\.(html|css|js|svg)", name) and not name.startswith("/")
                and path.resolve().is_relative_to(target.resolve()), "Invalid output " + name)
        if not check:
            path.parent.mkdir(exist_ok=True, parents=True)
            path.write_bytes(body.encode())
        require(path.read_bytes() == body.encode(), "Page differs " + name)
    for p in target.rglob("*"):
        require(not p.is_symlink() and (p.is_dir() or p.relative_to(target).as_posix() in pages),
                "Unexpected publication file " + str(p))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--check", action="store_true")
    group.add_argument("--sync-docs", action="store_true")
    args = parser.parse_args()
    entries, counts = catalog(), metrics()
    update_readmes(counts, args.sync_docs)
    if args.sync_docs:
        return
    # Build from the generator in memory. Never take HTML or logs from a previous run.
    results, audit = verify.main([])
    pages = research_pages.render(site.outputs(), entries, counts, results, audit)
    pages = journal.render(pages)
    publish(pages, ROOT / "public", args.check)
    print("Pages edition", len(pages), "files", counts)


if __name__ == "__main__":
    main()
