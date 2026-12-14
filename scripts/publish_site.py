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


def overview(entries, metrics):
    books = journal.load()
    graph = trace_reports.resolve(books)
    groups = {"overview": "企业综合 · Company", "focus": "企业专项 · Focus",
              "topic": "跨企业专题 · Comparative"}
    reports = [b for form in groups for b in books.values() if b["form"] == form]
    versions = {s["version"] for s in graph["spans"].values()}
    lines = [START, "## 研究报告 · Reports", "",
             f"{len(reports)} 篇报告的 {len(graph['findings'])} 项论点关联 {len(versions)} 个文档版本、"
             f"{len(graph['proofs'])} 条不同的 Lean 定理。"
             "同一定理可以支撑多个章节。", "",
             "| 类型 · Scope | 中文原稿 · Chinese text | Research question |",
             "| --- | --- | --- |"]
    for b in reports:
        title, question = (b[key].replace("|", "&#124;") for key in ("name", "title"))
        lines.append(f"| {groups[b['form']]} | [{title}]({b['file']}) | {question} |")
    lines.extend(["", f"Across the repository, the [catalog](research/studies/catalog.json) lists "
                  f"{metrics['catalog']} document versions. The [agreement registry](research/inventory/agreements.json) "
                  f"contains {metrics['objects']} standalone Lean models. "
                  "A model may cover only part of an agreement. Report counts refer to cited evidence only.",
                  "", "<details><summary>实验与方法研究 · Experiments and methods</summary>", "",
                  *[f"- [{r['zh-CN']['title']}]({r['file']}) · {r['en']['title']}" for r in entries],
                  "", "</details>", END])
    return "\n".join(lines)


def update_readme(block, sync):
    path = ROOT / "README.md"
    text = path.read_text(encoding="utf-8")
    require(text.count(START) == text.count(END) == 1 and text.index(START) < text.index(END),
            "Missing README boundaries")
    new = text[:text.index(START)] + block + text[text.index(END) + len(END):]
    if sync:
        path.write_text(new, encoding="utf-8", newline="\n")
    require(sync or text == new, "README drift. Run uv run python scripts/publish_site.py --sync-docs")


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
    update_readme(overview(entries, counts), args.sync_docs)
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
