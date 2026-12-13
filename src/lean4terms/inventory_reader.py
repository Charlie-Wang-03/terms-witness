"""Private, offline reader. No captured markup, remote resources or export to the site."""
import base64
import hashlib
from html import escape as esc
import json
import re

from .inventory import ROOT, associations, editions, entries, require, totals


PRODUCTS = dict(Doubao="豆包", Douyin="抖音", Xigua="西瓜视频", Toutiao="今日头条", Jianying="剪映",
                Feishu="飞书", Volcengine="火山引擎", Coze="扣子", TraeLite="TRAE 轻享版",
                WeChat="微信", Taobao="淘宝", Account="微软账号", MediaServices="Apple 媒体服务")
KINDS = dict(title="题名", date="日期", heading="标题", chrome="页面外围", contents="目录",
             separator="分隔", appendix="附件入口", paragraph="段落", item="子项", number="编号",
             row="行首", cell="单元格")
SCOPES = dict(personal_candidate="个人候选", mixed="混合适用", organization="组织场景",
              minor_or_guardian="未成年人或监护人", structure="说明或结构")
OVERLAPS = dict(layout="仅结构", partial="部分相交", whole="区间包含本段")
SCRIPT = """
const query = document.querySelector('input'), pick = document.querySelector('select');
const rows = Array.from(document.querySelectorAll('article'));
function filter() {
  let visible = 0;
  const key = query.value.trim().toLowerCase();
  for (const row of rows) {
    row.hidden = !(row.classList.contains(pick.value) && row.textContent.toLowerCase().includes(key));
    if (!row.hidden) ++visible;
  }
  document.querySelector('output').textContent = visible + ' / ' + rows.length;
}
query.oninput = pick.onchange = filter;
filter();
"""
CSS = """
*{box-sizing:border-box}body{margin:auto;max-width:1024px;padding:2rem 5% 6rem;background:#f7f6f1;
color:#202d31;font:16px/1.7 system-ui,sans-serif;overflow-wrap:anywhere}h1{line-height:1.3}
header,b,a{color:#00635d}header{font-weight:bold}a{text-underline-offset:4px}
small,summary,output{color:#53646b}summary{cursor:pointer}main{margin-top:1rem}
nav{position:sticky;top:0;background:#f7f6f1;padding:12px 0;display:flex;gap:10px;align-items:center}
input,select{min-width:0;font:inherit;color:inherit;border:1px solid #bfcac7;background:white;
padding:7px;border-radius:6px}input{flex:1}output{font-size:13px}
article{background:white;border:1px solid #e0e3df;padding:1em 1.3em;margin-bottom:.7em;border-radius:8px;
scroll-margin-top:100px}article:target{border-color:#00726a}article.layout{background:#eeeee8}
h3,p{margin:.5em 0}strong{color:#9a4217}pre{white-space:pre-wrap;overflow-wrap:anywhere;
font:1em/1.8 system-ui,sans-serif;border-left:3px solid #bccdc9;padding-left:1em}
@media(max-width:560px){nav{flex-wrap:wrap}input{flex-basis:100%}body{padding:1rem}}
"""


def page(title, intro, choices, body):
    sha = base64.b64encode(hashlib.sha256(SCRIPT.encode()).digest()).decode()
    options = "".join(f'<option value="{key}">{value}</option>' for key, value in choices.items())
    return f"""<!doctype html><html lang="zh-CN"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline';
script-src 'sha256-{sha}'; base-uri 'none'; form-action 'none'">
<title>{esc(title)}</title><style>{CSS}</style><body id="top">
<header><a href="index.html">协议盘点</a>　/　本地留存件 · 含原文，请勿上传或转发</header>
<h1>{esc(title)}</h1>{intro}
<nav><input type="search" placeholder="搜索本页，包括折叠原文和证据编号" aria-label="检索本页">
<select aria-label="筛选"><option value="all">全部</option>{options}</select><output></output></nav>
<main>{body}</main><a href="#top">回到顶部</a><script>{SCRIPT}</script></body></html>"""


def dependency(ref):
    title, _, dest = ref.partition("@")
    if not dest:
        return esc(title) + "（待取证或核对版本）"
    return f'<a href="{esc(dest)}.html">{esc(title)} · {esc(dest)}</a>（候选）'


def card(row, text, longest):
    i, j = row["start"], row["end"]
    tags = list(row["flags"])
    if "review" in row:
        tags.append("review")
    if i == longest:
        tags.append("longest")
    label = ("结构" if "layout" in tags else "未选" if "unselected" in tags else
             "关联模型待核" if "related_model_pending" in tags else "旧选段相交")
    label += " · 最长正文" if i == longest else ""
    section = row["section_start"]
    context = f' · 章首 @{section}' if section is not None and section != i else ""
    info = f'<small>{KINDS[row["kind"]]}{context} · [{i}, {j}) · {label}</small>'
    if "reading" in row:
        note = row["reading"]
        info += f'<h3>{esc(note["topic"])}</h3>{esc(note["role"])} · {SCOPES[note["scope"]]}'
        if note["question"]:
            info += "<p>待核　" + esc(note["question"]) + "</p>"
        if note["references"]:
            info += "<p>关联　" + " / ".join(map(dependency, note["references"])) + "</p>"
    if "review" in row:
        info += "<p><strong>" + esc(row["review"]) + "</strong></p>"
    for hit in row["hits"]:
        info += (f'<p><b>{esc(hit["id"])}</b>　{OVERLAPS[hit["overlap"]]} '
                 f'[{hit["start"]}, {hit["end"]}) · 旧范围 [{hit["source_start"]}, {hit["source_end"]})</p>')
        if hit["related"]:
            data = esc(json.dumps(hit["related"], indent=2, ensure_ascii=False))
            info += f"<details><summary>旧选段的关联记录，不能据此认定本段已证明</summary><code>{data}</code></details>"
    opened = "" if "reading" in row or "layout" in tags else " open"
    return (f'<article id="u{i}" class="all {" ".join(tags)}"><a href="#u{i}">{esc(row["locator"])}</a>　'
            f'{info}<details{opened}><summary>留存文本 · {j-i} 字符</summary>'
            f'<pre>{esc(text[i:j])}</pre></details></article>')


def build(records, catalog):
    folder = ROOT / ".cache/inventory"
    require(folder.resolve() == ROOT.resolve() / ".cache/inventory", "Unsafe reader directory")
    folder.mkdir(parents=True, exist_ok=True)

    def save(name, html):
        dest = folder / name
        require(dest.resolve() == dest and (not dest.exists() or dest.stat().st_nlink == 1), "Unsafe reader file")
        dest.write_text(html, encoding="utf-8", newline="\n")

    links, docs, cards = associations(), editions(), []
    for k in sorted(catalog, key=lambda x: (x not in ("B", "D"), catalog[x]["path"])):
        require(re.fullmatch("[A-Z][A-Z0-9]*", k), "Invalid alias")
        rec = records[k]
        path, v = docs[k]
        org, product, country, name, edition = path.split("/")
        title = f"{PRODUCTS.get(product, product)} · {name} · {k}"
        rows = list(entries(rec, links))
        c = catalog[k]["counts"]
        status = "逐项初读 · 待独立复核" if c["notes"] else "仅结构盘点 · 待核读"
        stats = f'正文 {c["body"]}　触及 {c["selected"]}　未选 {c["unselected"]}　旧选段 {c["sources"]}'
        dates = "　".join(label + " " + (v.get(key) or "未知") for label, key in
                          (("生效", "effective_on"), ("更新", "last_updated_on"), ("观察", "observed_at")))
        flags = "pilot" if c["notes"] else "pending"
        if any("review" in row for row in rows):
            flags += " review"
        cards.append(f'<article class="all {flags} {org}"><small>{org} · {country} · {edition} · {status}</small>'
                     f'<h3><a href="{k}.html">{esc(title)}</a></h3>{stats}<br>'
                     f'<a href="{k}.html#u{c["longest"][0]}">查看最长正文</a></article>')
        intro = (f'<small>{esc(path)}<br>{esc(dates)}</small><p>{status}　{stats}</p>'
                 '<p>区间只表示字符交集。章首与编号供导航，同号按位置区分。表格按文本顺序阅读。'
                 '原文指留存提取文本，图片、动态内容和外链另核。</p>')
        body = "".join(card(row, rec[3], c["longest"][0]) for row in rows)
        choices = dict(unselected="正文未选", selected="旧选段触及", related_model_pending="关联模型待核",
                       layout="题名与版面", longest="最长正文")
        if c["notes"]:
            choices["external_dependency"] = "跨文件线索"
        if "review" in flags:
            choices["review"] = "重点待查"
        save(k + ".html", page(title, intro, choices, body))
    t = totals(catalog)
    intro = (f'<p>{t["versions"]} 个版本 · {t["body"]:,} 个正文单元 · {t["unselected"]:,} 个未被旧选段触及。</p>'
             '<p>先读 <a href="B.html">豆包</a> 或 <a href="D.html">抖音</a> 的逐项笔记。'
             '其余版本按留存排版拆分。一个段落可含多项规则，旧选段也可能跨越多段。'
             '这些数字不能换算为 Lean 证明覆盖率。美国版与大陆版本分列。</p>')
    choices = dict(pilot="逐项初读", pending="待核读", ByteDance="字节跳动 · 中国大陆",
                   USDS="USDS · 美国", review="重点待查")
    save("index.html", page("留存协议与研究空白", intro, choices, "".join(cards)))
    return folder / "index.html"


def markdown(records, catalog):
    """An offline review sheet, derived entirely from metadata."""
    def cell(value):
        return esc(str(value)).replace("|", "&#124;").replace("\n", " ")

    def line(*fields):
        return "| " + " | ".join(map(cell, fields)) + " |"

    links, t = associations(), totals(catalog)
    out = ["# 协议盘点与逐条核读", "",
           f'共 {t["versions"]} 个版本，{t["body"]:,} 个正文单元。旧选段触及 {t["selected"]:,} 个，'
           f'未触及 {t["unselected"]:,} 个。一个单元可含多项规范。表中没有证明覆盖率。', "",
           "## 各产品的留存版本", "",
           "每行代表一个版本。日期前缀区分生效、更新、观察。最长段用起始字符位置标识，供检查合并和断行。"
           "用 uv run lean4terms inventory 代号 --clause @位置 回查。", "",
           "|代号|版本路径|提取字符|结构单元|正文|旧选段触及|未选|最长段|核读笔记|",
           "|---|---|---:|---:|---:|---:|---:|---:|---:|"]
    issues = []
    for k in sorted(catalog, key=lambda x: catalog[x]["path"]):
        c = catalog[k]["counts"]
        out.append(line(k, catalog[k]["path"], c["characters"], c["units"], c["body"], c["selected"],
                        c["unselected"], "@" + str(c["longest"][0]), c["notes"]))
        for r in entries(records[k], links):
            if "review" in r:
                issues.append(line(k, r["locator"], "@" + str(r["start"]), r["review"]))
    out.extend(["", "## 重点核查位置", "", "|版本|原号|位置|复查理由|", "|---|---|---|---|", *issues])
    for k, (doc, notes, _, _) in records.items():
        if not notes:
            continue
        product = catalog[k]["path"].split("/")[1]
        out.extend(["", f"## {PRODUCTS.get(product, product)} · {k}", "", catalog[k]["path"], "",
                    "初读草稿。未选表示没有旧区间相交。仅结构表示交集落在题名或版面。关联只作检索，"
                    "待核问题不构成事实判断。外部材料中带 @ 的代号为候选版本，余者待定位。", ""])
        for row in entries(records[k], links):
            read = row["reading"]
            if row["start"] == 0 or row["kind"] == "heading":
                chapter = (row["locator"] + "　" + read["topic"]) if row["start"] else "卷首"
                out.extend(["", "### " + cell(chapter), "",
                            "|位置|条号|主题|类型及范围|旧选段|待核问题|外部材料|",
                            "|---|---|---|---|---|---|---|---|"])
            hits = "、".join(h["id"] + " " + OVERLAPS[h["overlap"]] for h in row["hits"])
            out.append(line("@" + str(row["start"]), row["locator"], read["topic"],
                            read["role"] + " · " + SCOPES[read["scope"]],
                            hits or ("未选" if "unselected" in row["flags"] else "—"),
                            read["question"] or "—", "、".join(read["references"]) or "—"))
    return "\n".join(out) + "\n"
