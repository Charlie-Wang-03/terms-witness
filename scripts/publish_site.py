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
from scripts import journal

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
    return "\n".join([START, "## 研究目录 · Research", "",
        f"版本目录收录 {metrics['catalog']} 份文档版本，独立 Lean 协议登记 {metrics['objects']} 份。"
        f"公众读本的 {metrics['topics']} 个专题选用 {metrics['reader']} 份文档中的 "
        f"{metrics['notes']} 条规则解读，含 {metrics['questions']} 项分析，其中 {metrics['modeled']} 项已有模型。",
        "", "两轮盲测的样本独立登记。文档、规则、已建模问题和定理分别计数，不能相加计算覆盖率。",
        "", *[f"- [{r['zh-CN']['title']}]({r['file']}) · {r['en']['title']}" for r in entries],
        "", "目录与统计由 [发布脚本](scripts/publish_site.py) 生成。维护入口见[资料索引](docs/sources.md)。", END])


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
