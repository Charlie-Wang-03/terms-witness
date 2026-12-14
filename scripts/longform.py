"""Chinese editorial layer for the Pages edition. Leave the frozen reader intact."""
import re

from lean4terms import reading, studies
from lean4terms.site import ROOT, h, records, route, safe_url, source_name
from lean4terms.studies import require


BOOK = ROOT / "web/essays"
STUDIES = {row["id"]: row["zh-CN"]["title"] for row in studies.load(ROOT / "web/research.json")}
PAGES = {f"{group}/{row['slug']}.html": row
         for group, rows in (("companies", reading.COMPANIES), ("reports", reading.REPORTS))
         for row in rows}


def comparison(block, name):
    caption, *lines = block.splitlines()
    rows = [line[1:-1].split("|") for line in lines]
    require(len(rows) > 1 and all(line.startswith("|") and line.endswith("|") for line in lines)
            and all(len(row) == len(rows[0]) and all(cell.strip() for cell in row) for row in rows),
            name + " malformed comparison")
    titles = "".join(f'<th scope="col">{h(cell)}</th>' for cell in rows[0])
    body = ""
    for label, *values in rows[1:]:
        cells = "".join(f"<td>{h(cell)}</td>" for cell in values)
        body += f'<tr><th scope="row">{h(label)}</th>{cells}</tr>'
    return (f'<div class="compare-scroll" role="region" tabindex="0" aria-label="{h(caption[4:])}">'
            f'<table><caption>{h(caption[4:])}</caption><thead><tr>{titles}</tr></thead>'
            f'<tbody>{body}</tbody></table></div>')


def manuscript(name, text, reader):
    """Render a limited, escaped format. Links only target registered records."""
    parts = text.strip().split("\n\n")
    lead, blocks = parts[0], parts[1:]
    require(lead and "[" not in lead and "\n" not in lead and not lead.startswith("#"), name)
    sections, refs, prose = [], {}, []
    for block in blocks:
        if block.startswith("### "):
            prose.append(comparison(block, name))
            continue
        require(block.strip() and "\n" not in block, name + " unexpected line break")
        if block.startswith("## "):
            title = block[3:].strip()
            require(title and "[" not in title, name + " invalid heading")
            anchor = f"part-{len(sections) + 1}"
            sections.append((anchor, title))
            prose.append(f'<h2 id="{anchor}">{h(title)}</h2>')
            continue
        paragraph = block.partition("[")[0]
        tokens = re.findall(r"\[([A-Z]+\d+|[a-z-]+)\]", block)
        require(sections and paragraph and "]" not in paragraph and not paragraph.startswith("#")
                and block == paragraph + "".join(f"[{k}]" for k in tokens),
                name + " invalid paragraph " + block[:32])
        citations = []
        for key in tokens:
            if key in reading.RULES:
                anchor = "" if key in refs else f' id="cite-{key}"'
                number = refs.setdefault(key, len(refs) + 1)
                target = f"note-{key}"
                label = f'查看注 {number}，{reader.article(key)}'
                citations.append(f'<sup><a{anchor} href="#{target}" aria-label="{label}" '
                                 f'title="{h(reader.rule_text(key))}">{number}</a></sup>')
            elif key in STUDIES:
                href = reader.href("research/" + key)
                citations.append(f'<a class="reason" href="{href}">延伸研究 · {h(STUDIES[key])} ↗</a>')
            else:
                q = reading.QUESTIONS.get(key)
                require(q and q.get("model") and q.get("theorems"), name + " unknown reference " + key)
                href = reader.question_link(key)
                citations.append(f'<a class="reason" href="{href}" title="{h(q["question"])}">推演与证明 ↗</a>')
        prose.append(f'<p>{h(paragraph)}{"".join(citations)}</p>')
    require(refs and sections, name + " missing sources or sections")
    return lead, sections, "".join(prose), refs


def research_text(key):
    path = BOOK / "research" / (key + ".md")
    blocks = []
    for paragraph in path.read_text(encoding="utf-8").strip().split("\n\n"):
        require(paragraph and "\n" not in paragraph, "Invalid paragraph " + key)
        if paragraph.startswith("## "):
            blocks.append(f"<h2>{h(paragraph[3:])}</h2>")
        else:
            blocks.append(f"<p>{h(paragraph)}</p>")
    return '<section class="study-text">' + "".join(blocks) + "</section>"


def endnotes(reader, refs):
    items = []
    for key, number in refs.items():
        v = reader.versions[reading.rule_source(key)]
        title = h(source_name("zh-CN", v))
        dates = " · ".join(label + " " + h(v[field][:10])
                           for field, label in (("effective_on", "生效"), ("last_updated_on", "更新"),
                                                ("observed_at", "留存")) if v.get(field))
        items.append(f"""<li id="note-{key}"><a class="back" href="#cite-{key}" aria-label="回到注 {number} 处">{number} ↑</a>
          <div><strong>{title} · {reader.article(key)}</strong><p>{h(reader.rule_text(key))}</p>
          <small>{dates}</small>
          <a href="{reader.href('rules', key)}">条款定位</a>
          <a href="{safe_url(v['official_url'])}">官方原文 ↗</a></div></li>""")
    return "".join(items)


def appendix(name, old, reader, related):
    row = PAGES[name]
    if name.startswith("companies/"):
        # Retain legacy step anchors, comparisons and links to registered cases.
        content = old.split('<article class="article-body longform">', 1)[1].split('</article>', 1)[0]
        docs = old.split('<nav>', 1)[1].split('</nav>', 1)[0]
        return (f'<details class="supplement"><summary>相关问题与对照案例</summary>{content}</details>'
                f'<details><summary>本产品的协议与版本</summary><div class="more-links">{docs}</div></details>'
                + related)
    groups = [reader.exercise(row["slug"])]
    for qid in row["questions"]:
        chapter = reader.chapter(qid)
        # The last chapter of a volume can include the introduction to the next volume.
        chapter = re.sub(r"<p># .*?(?=<p>条款解读</p>)", "", chapter, flags=re.S)
        title = h(reading.FEATURES["stories"][qid]["zh-CN"]["title"])
        groups.append(f'<details class="supplement"><summary>{title}</summary>{chapter}</details>')
    return "".join(groups) + reader.related(row)


def render(name, body, related=""):
    row = PAGES[name]["zh-CN"]
    company = name.startswith("companies/")
    reader = reading.Reader("zh-CN", records("findings"))
    reader.path = route("zh-CN", name)
    text = (BOOK / name).with_suffix(".md").read_text(encoding="utf-8")
    lead, sections, prose, refs = manuscript(name, text, reader)
    nav = "".join(f'<a data-toc-link href="#{anchor}">{h(label)}</a>'
                  for anchor, label in sections + [("proofs", "推演与复核"), ("evidence", "条款与版本")])
    prefix, rest = body.split('<main class="shell" id="content">', 1)
    old, suffix = rest.split("</main>", 1)
    further = appendix(name, old, reader, related)
    section = "企业深读" if company else "行业专题"
    label = h(row["name" if company else "tag"])
    versions = {reading.rule_source(k) for k in refs}
    regions = {"CN": "中国大陆", "US": "美国"}
    scope = "、".join(regions[k] for k in sorted({reader.versions[v]["country_version"] for v in versions}))
    return f"""{prefix}<main class="shell" id="content">
      <header class="article-header essay-head">
        <a href="../{name.split('/')[0]}.html">← {section}</a>　{label}
        <h1>{h(row["title"])}</h1><p class="lede">{h(lead)}</p>
        <p class="small-note">{scope}　·　研究草稿　·　假设案例　·　<a href="#evidence">{len(versions)} 份文件，{len(refs)} 条注释</a></p>
      </header>
      <div class="reader-layout essay-layout">
        <aside class="reader-toc"><strong>本篇目录</strong><nav>{nav}</nav></aside>
        <article class="article-body longform">
          <div class="essay">{prose}</div>
          <aside class="limits">本文依据留存版本讨论条款。例子用于比较解释，未查验个人交易或后台操作。证明只检验给定假设下的推论，原文解读待独立复核。</aside>
          <div id="proofs"><h2>推演与复核</h2>{further}</div>
          <div id="evidence"><h2>条款与版本</h2>
            <p>以下为条款概述。留存日期记录本项目取得材料的时间，官方链接可能已更新。</p>
            <ol class="endnotes">{endnotes(reader, refs)}</ol>
          </div>
        </article>
      </div></main>{suffix}"""
