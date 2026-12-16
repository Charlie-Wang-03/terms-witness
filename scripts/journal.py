"""Static reading edition. Only catalogued manuscripts become pages."""
import posixpath
import re
from urllib.parse import urlsplit

from lean4terms import reading, studies
from lean4terms.site import ROOT, REPO_URL, LOCALES, link, route, h, page, safe_url
from lean4terms.studies import require
from scripts import company_index, trace_reports


CASE_STUDIES = ("ticket-refund", "broker-source", "stream-exit")


def settings():
    return studies.load(ROOT / "web/journal.json")


def load():
    return trace_reports.catalog(settings())


def slug(s):
    return re.sub(r"[^\w-]", "", s.lower().replace(" ", "-"))


class Article:
    def __init__(self, books, record):
        self.record = record
        self.routes = {r["file"]: r["path"] for r in books.values()}

    def url(self, url):
        if url.startswith("https://"):
            return safe_url(url)
        u = urlsplit(url)
        require(not u.scheme and not u.netloc and not u.query, url)
        source = self.record["file"]
        dest = posixpath.normpath(posixpath.join(posixpath.dirname(source), u.path)) if u.path else source
        require(not dest.startswith(("/", "..", ".")) and (ROOT/dest).is_file(), dest)
        ref = "#" + u.fragment if u.fragment else ""
        if dest in self.routes:
            return h(link(self.record["path"], self.routes[dest]) + ref)
        return safe_url(REPO_URL + "/blob/main/" + dest + ref)

    def inline(self, text):
        pattern = r"\[([^\]]+)\]\(([^)]+)\)|\*\*([^*]+)\*\*|`([^`]+)`"
        parts, i = [], 0
        for m in re.finditer(pattern, text):
            parts.append(h(text[i:m.start()]))
            label, url, bold, code = m.groups()
            if label:
                parts.append(f'<a href="{self.url(url)}">{self.inline(label)}</a>')
            elif bold:
                parts.append(f"<strong>{h(bold)}</strong>")
            else:
                parts.append(f"<code>{h(code)}</code>")
            i = m.end()
        return "".join(parts) + h(text[i:])

    def diagram(self, lines):
        nodes, body = {}, []
        for line in lines[1:]:
            if not line.strip():
                continue
            nodes.update(re.findall(r'([A-Z])\["([^"]+)"\]', line))
            a = nodes[line.strip()[0]]
            action, b = re.findall(r'"([^"]+)"', line)[-2:]
            arrow = "⇢" if "-.->" in line else "→"
            body.append(f"<li><b>{h(a)}</b><span>{h(action)} {arrow}</span><b>{h(b)}</b></li>")
        return '<ul class="connections">' + "".join(body) + "</ul>"

    def body(self):
        toc, body, pending = [], [], ""
        lines = self.record["text"].splitlines()
        while lines:
            s = lines.pop(0).strip()
            if not s:
                continue
            anchor = re.fullmatch(r'<a id="([a-z-]+)"></a>', s)
            if anchor:
                pending = anchor[1]
            elif s.startswith(("## ", "### ")):
                prefix, title = s.split(" ", 1)
                tag, ident = "h" + str(len(prefix)), pending or slug(title)
                pending = ""
                for key, finding in self.record.get("findings", {}).items():
                    if finding["section"] == title and prefix == "##":
                        body.append(f'<span class="claim-anchor" id="claim-{h(key)}"></span>')
                body.append(f'<{tag} id="{h(ident)}">{self.inline(title)}</{tag}>')
                if prefix == "##":
                    toc.append(f'<a href="#{h(ident)}">{h(title)}</a>')
            elif s.startswith("```"):
                block = []
                while lines and lines[0].strip() != "```":
                    block.append(lines.pop(0))
                require(lines, "Unclosed block")
                lines.pop(0)
                body.append(self.diagram(block) if s == "```mermaid" else
                            "<pre><code>" + h("\n".join(block)) + "</code></pre>")
            elif s.startswith("|"):
                rows = [s]
                while lines and lines[0].startswith("|"):
                    rows.append(lines.pop(0))
                require(len(rows) >= 3 and re.fullmatch(r"[-| :]+", rows[1]), rows[0])
                cells = [r.strip("| ").split("|") for r in rows]
                require(len(set(map(len, cells))) == 1, "Column shift " + rows[0])
                def row(parts, tag):
                    return "<tr>" + "".join(f"<{tag}>{self.inline(v.strip())}</{tag}>" for v in parts) + "</tr>"
                body.append('<div class="sheet" tabindex="0"><table><thead>' + row(cells[0], "th")
                            + "</thead><tbody>" + "".join(row(r, "td") for r in cells[2:]) + "</tbody></table></div>")
            elif s.startswith("- "):
                items = [s[2:]]
                while lines and lines[0].startswith("- "):
                    items.append(lines.pop(0)[2:].strip())
                body.append("<ul>" + "".join("<li>"+self.inline(t)+"</li>" for t in items) + "</ul>")
            elif s == "---":
                body.append("<hr>")
            elif s.startswith("> "):
                body.append("<blockquote>"+self.inline(s[2:])+"</blockquote>")
            else:
                body.append("<p>"+self.inline(s)+"</p>")
        require(not pending and toc, self.record["id"])
        return "".join(toc), "\n".join(body)


NAV = [("index", "首页", "Home"),
       ("companies", "企业研究", "Companies"), ("reports", "专题研究", "Topics"),
       ("method", "研究方法", "Method"), ("contribute", "参与贡献", "Contribute"),
       ("discoveries", "报告检索", "Search")]


class Edition:
    def __init__(self, books, lang, graph=None, companies=None):
        self.settings = settings()
        self.graph = graph if graph is not None else trace_reports.resolve(books)
        self.companies = companies if companies is not None else company_index.build(self.graph)
        self.books = books
        self.lang = lang
        self.zh = lang == "zh-CN"

    def t(self, cn, en):
        return cn if self.zh else en

    def item(self, key, path, compact=False):
        r = self.books[key]
        kind, tag, title = (h(r[k]) for k in (("kind","label","name") if self.zh
                                                      else ("type","service","title")))
        url = link(path, r["path"])
        references = sorted(set(re.findall(r"\d{4}-\d{2}-\d{2}|\d+(?:\.\d+)+", r["text"])))
        group = self.settings["groups"][r["group"]]
        for slug in r["findings"]:
            record = self.graph["findings"][key+"/"+slug]
            for ref in record["spans"]:
                span = self.graph["spans"][ref]
                references.extend([span["article"], span["version"]])
        references = sorted(set(references))
        words = [r[k] for k in ("keywords","label","name","service","title","kind","type")]
        if key in CASE_STUDIES:
            words.extend(["司法案例 真实争议 研究稿", "court case dispute", r["claim"], r["summary"]])
        terms = h(" ".join(words + references + group + [x["section"] for x in r["findings"].values()]))
        if compact:
            return f'<p data-terms="{terms}"><small>{kind}　/　{tag}</small><a href="{url}">{title}</a></p>'
        return (f'<article class="study-row" data-terms="{terms}"><div class="rubric">{kind}　/　{tag}</div>'
                f'<h3><a href="{url}">{title}</a></h3></article>')

    def report(self, r):
        title = self.t(r["name"], r["title"])
        path = r["path"]
        kind = self.t(r["kind"], r["type"])
        tag = self.t(r["label"], r["service"])
        status = ""
        heading = h(title)
        if self.zh:
            heading = re.sub(r"([^，]{2,9}？)$", r'<span class="title-end">\1</span>', heading)
            status = '<a class="review-link" href="#challenge">研究稿 · 查看复核问题与结论边界 ↓</a>'
        intro = (f'<header class="paper-head"><div class="rubric">{h(kind)}　/　{h(tag)}</div>'
                 f'<h1>{heading}</h1>{status}</header>')
        if self.zh:
            toc, article = Article(self.books, r).body()
            if r["form"] != "index":
                toc += '<a href="#evidence">按论点核对证据</a>'
            body = f"""<div class="paper-layout"><aside><details open><summary>本文目录</summary><nav>{toc}
              <a href="#challenge">复核与回应</a></nav></details></aside>
              <article class="manuscript">{article}{self.evidence(r)}
              <section id="challenge" class="challenge"><h2>复核与回应</h2><p>{h(r['review'])}</p>
              <p>研究稿。模型检验以文中解释为限，独立语义复核尚未完成。文中修订为研究建议，不代表企业已采纳。</p>
              <a href="../contribute.html">参与贡献 →</a>　<a href="../changes.html">修订记录</a>
              </section></article></div>"""
        else:
            original = link(path, route("zh-CN", path))
            body = f"""<article class="manuscript digest"><h2>English summary</h2><p>{h(r['summary'])}</p>
              <p>The full analysis, counterexamples and proposed changes are in Chinese.
              The formal results are conditional. Independent interpretation review remains open.</p>
              <a class="read-on" lang="zh-CN" href="{original}">阅读全文与证据 · Read in Chinese →</a>
              <p><a href="../contribute.html#safety">Challenge an assumption</a></p></article>"""
        return page(title, intro+body, self.lang, route(self.lang,path), description=self.t(r["claim"],r["summary"]))

    def home(self):
        s = self.t
        values = [
            (sum(r["form"] != "index" for r in self.books.values()), s("报告", "Reports")),
            (len({span["version"] for span in self.graph["spans"].values()}), s("引用文献", "Cited editions")),
            (len(self.graph["proofs"]), s("关联定理", "Linked theorems"))]
        counts = "".join(f"<div><dt>{label}</dt><dd>{n}</dd></div>" for n,label in values)

        questions = [
            s("同买两张票，为什么第二张只退八成？", "Why was the second ticket only 80% refunded?"),
            s("带看后三天经别家成交，算跳单吗？", "Does closing through another broker prove a breach?"),
            s("平台还欠合作费，主播能否转投竞品？", "Can a streamer leave if fees remain unpaid?")]
        cases = "".join(
            f'<li><a href="{h(self.books[key]["path"])}">'
            f'<span>{h(self.books[key]["label" if self.zh else "service"])}</span>{h(question)} →</a></li>'
            for key, question in zip(CASE_STUDIES, questions, strict=True))
        return f"""<nav class="community-project" aria-label="LEAN-CHINA-LAW">
          <strong>LEAN-CHINA-LAW</strong>
          <span>{s("中国法律体系形式化建模与立法验证","Formal modeling and legislative verification of Chinese law")}</span>
          <div><a href="https://github.com/lean-cn-law/lean-cn-law">{s("GitHub 仓库","GitHub repo")} ↗</a>
          <a href="{s("https://lean-cn-law.com/","https://lean-cn-law.com/en/")}">{s("项目官网","Project website")} ↗</a></div>
        </nav>
        <section class="opening">
          <div><div class="rubric">Lean4Terms</div>
          <h1>{s("从现实争议<br>读懂企业协议","Real disputes and<br>enterprise terms")}</h1>
          <p>{s("退票、索赔、解约，哪一项事实能改变结果？我们核对法院记载的约定，用 Lean 4 检验相反情形，再看修订会让谁受益、谁承担代价。","What changes the outcome of a refund, a claim or an early exit? We trace the terms recorded by courts, test counterexamples in Lean 4 and examine who benefits from a revision and who bears its costs.")}</p>
          <div class="opening-actions" id="join">
          <a class="primary-read" href="discoveries.html">{s("浏览研究报告","Browse studies")} →</a>
          <a class="lesson-link" href="method.html">{s("研究方法","Our method")} →</a>
          <a class="lesson-link" href="contribute.html">{s("参与贡献","Contribute")} →</a></div></div>
          <section class="case-list" aria-labelledby="case-title">
          <h2 id="case-title">{s("司法案例 · 研究稿","Court cases · Research drafts")}</h2>
          <ol>{cases}</ol></section></section>
        <section class="portals"><div><h2>{s("判决能说明什么？","What do the judgments establish?")}</h2>
        <p>{s("法院判补退第二张票款的两成。我们能从约定推导出区分原购与再购需要哪些记录。平台用了什么算法、买家实际收到多少钱，公开案例没有交代。","The court ordered a refund of the remaining 20% on the second ticket. We can test which records distinguish earlier purchases from later ones. The case gives neither the platform’s algorithm nor proof of payment.")}</p>
        <a href="{REPO_URL}/blob/main/research/disputes/README.md">{s("案例调查与反证","Survey and counterevidence (Chinese)")} ↗</a> ·
        <a href="{REPO_URL}/blob/main/research/disputes/lounge.md">{s("机场贵宾厅事件核查","Airport lounge inquiry (Chinese)")} ↗</a></div>
        <div><h2>{s("仍需流程证据","Open questions")}</h2>
        <p>{s("零欠费能否安全注销？退订后还有扣款指令吗？通知发出后还剩多久回应？这些是模型问题，尚待真实流程核对。","Can a zero balance hide a later bill? Can payment instructions survive cancellation? Is there time to respond? Operational evidence is still needed.")}</p>
        <a href="studies/account-cutoff.html">{s("注销","Billing")}</a> ·
        <a href="studies/baidu-netdisk.html">{s("退订","Cancellation")}</a> ·
        <a href="studies/notice-opportunity.html">{s("通知","Notices")}</a> ·
        <a href="{REPO_URL}/blob/main/research/disputes/reassessment.md">{s("既有研究复评","Reassessment (Chinese)")} ↗</a></div></section>
        <section class="portals"><div><h2><a href="companies.html">{s("企业研究","Company studies")} →</a></h2>
        <p>{s("综合报告梳理一家企业多款产品之间的协议关系。专项报告聚焦某款产品或某项规则，追踪条文依据，检验不同解释下的结论。","Company reviews map the agreements governing a company’s products. Focused studies examine a single product or rule and test how alternative readings affect the outcome.")}</p></div>
        <div><h2><a href="reports.html">{s("专题研究","Comparative studies")} →</a></h2>
        <p>{s("跨企业专题报告围绕同一个问题，先划定可比的产品、主体与适用条件，再比较各家条款的写法、共同缺口和修订思路。","Comparative studies define a common question and establish which products, parties and conditions can be compared. They examine differences in wording, recurring gaps and possible revisions.")}</p></div></section>
        <section class="report-scope"><div><h2>{s("报告与证据","Reports and evidence")}</h2>
          <p>{s("文献包括法院案例和独立对照，按版本去重。数量不反映实际损失或协议覆盖率。","Cited editions include case records and separate comparisons. Counts do not measure losses or clause coverage.")}</p>
          <a class="lesson-link" href="discoveries.html">{s("按企业、条号或关键词检索","Search by company, clause or term")} →</a></div>
          <dl>{counts}</dl>
        </section>"""

    def directory(self, kind):
        s = self.t
        lookup = kind == "discoveries"
        if kind == "companies":
            title = s("企业研究", "Companies")
            lead = s("从一家企业的协议体系，读到一项权利在不同产品中的变化。","Follow rights and duties across one company’s products.")
            forms = ("overview", "focus")
        elif kind == "reports":
            title = s("专题研究", "Comparative studies")
            lead = s("选定一个共同标准，比较不同企业的条款能否提供同一种保障。","Compare the same safeguard under different companies’ terms.")
            forms = ("topic",)
        else:
            title = s("报告检索", "Search reports")
            lead = s("输入“司法案例”查找基于裁判的研究稿。也可按企业、产品、问题、版本日期或条号查找，用空格组合条件。","Search for “court case” to find studies based on judgments. Combine a company, product, issue, edition date or clause with spaces.")
            forms = ("overview", "focus", "topic")
        search = f"""<div class="issue-filter" hidden><label>{s("检索报告" if lookup else "筛选本页","Search reports" if lookup else "Filter this page")}
           <input type="search" placeholder="{s('输入检索词','Enter search terms')}"></label>
           <output aria-live="polite"></output></div>"""
        if not lookup and sum(r["form"] in forms for r in self.books.values()) <= 1:
            search = ""
        parts = []
        if lookup:
            ordered = [*CASE_STUDIES, *(k for k in self.books if k not in CASE_STUDIES)]
            parts.append('<div class="report-results">'+''.join(self.item(k, "discoveries.html", True)
                for k in ordered if self.books[k]["form"] in forms)+'</div>')
        else:
            for group, names in self.settings["groups"].items():
                rows = [self.item(k,kind+".html") for form in forms for k,r in self.books.items()
                        if r["form"] == form and r["group"] == group]
                if rows:
                    parts.append(f'<section class="collection"><h2>{h(s(*names))}</h2><div>{"".join(rows)}</div></section>')
        return (f'<div class="issue-intro"><h1>{title}</h1><p>{lead}</p>{search}</div>'
                f'<div class="catalogue">{"".join(parts)}</div>')

    def company_name(self, key):
        return self.t(*self.settings["groups"].get(key, [key, key]))

    def evidence_directory(self):
        s = self.t
        links = []
        for company, rows in self.companies.items():
            label = h(self.company_name(company))
            count = len(rows)
            unit = s("个版本", "edition" if count == 1 else "editions")
            links.append(f'<a href="evidence/{company}.html">{label}<small>{count} {unit}</small></a>')
        return (f'<section id="evidence" class="edition-list"><h2>{s("协议与证明索引","Agreements and proofs")}</h2>'
                f'<p>{s("从企业查找文档版本、独立模型和报告依据。仅有原文定位的版本也会列出。","Browse editions, independent models and report evidence. Some editions have only been indexed.")}</p>'
                f'<div>{"".join(links)}</div></section>')

    def edition_row(self, row):
        s, v = self.t, row["source"]
        document = row["document"]
        label = self.settings["documents"].get(document, document) if self.zh else re.sub(
            r"(?<=[a-z])(?=[A-Z])", " ", document)
        for field, term in (("effective_on", s("生效","effective")), ("last_updated_on", s("更新","updated")),
                            ("observed_at", s("观察","observed"))):
            if v.get(field):
                date = term + " " + v[field][:10]
                break
        model = row["model"]
        state = s("独立模型","Independent model") if model else s("未登记独立模型","No independent model")

        def code(path, text):
            return f'<a href="{safe_url(REPO_URL + "/blob/main/" + path)}">{h(text)}</a>'

        links = [f'<a href="{safe_url(v["official_url"])}">{s("官方页面","Official page")}</a>',
                 code("corpus/"+row["path"]+"/outline.json", s("逐段定位","Text outline"))]
        if model:
            links.append(code(model, s("协议模型","Model")))
        details = []
        modules = {module.replace(".", "/")+".lean": list(names)
                   for module, names in sorted(row["modules"].items())}
        for name, path in row["linked"].items():
            short = name.split(".")[-1]
            if short not in modules.setdefault(path, []):
                modules[path].append(short)
        for path, names in modules.items():
            details.append(code(path, path.split("/")[-1]) + f' · <code>{h(", ".join(names))}</code>')
        related = [code(path, path.split("/")[-1]) for path in row["related"] if path not in modules]
        if related:
            label_studies = s("选段与早期研究", "Excerpt models and earlier studies")
            details.append(label_studies + " · " + " · ".join(related))
        for point in row["sections"].values():
            url = link(route(self.lang, "evidence/"+row["company"]+".html"), point["url"])
            details.append(f'<a lang="zh-CN" href="{url}">{h(point["section"])}</a>')
        extra = "".join(f"<li>{item}</li>" for item in details)
        return (f'<details><summary><strong>{h(label)}</strong><span>{h(row["region"])} · {h(date)} · {state}</span></summary>'
                f'<p><code>{h(v["id"])}</code></p><p>{"　".join(links)}</p>'
                + (f'<ul>{extra}</ul>' if extra else "") + '</details>')

    def company_evidence(self, company):
        s = self.t
        title = self.company_name(company) + s(" · 协议与证明", " · Agreements and proofs")
        rows = self.companies[company]
        products = {}
        for row in rows:
            products.setdefault(row["product"], []).append(self.edition_row(row))
        count = sum(bool(row["model"]) for row in rows)
        coverage = (s(f"其中 {count} 个已有独立协议模型。", f"Independent models: {count}.") if count
                    else s("尚未建立独立协议模型。", "No independent agreement models yet."))
        lead = s(f"收录 {len(rows)} 个文档版本。", f"Document editions: {len(rows)}. ") + coverage
        note = s("展开可查条文位置、相关证明与报告章节。模型只支持其覆盖范围内的判断。官方页面可能已换版。",
                 "Expand an edition for source locations, proofs and report sections. Models can be partial. Official pages may have changed.")
        body = [f'<div class="issue-intro"><a href="../companies.html#evidence">← {s("企业索引","Company index")}</a>'
                f'<h1>{h(self.company_name(company))} <span class="register-title">{s("协议与证明", "Agreements and proofs")}</span></h1>'
                f'<p>{lead}</p><p>{note}</p></div>']

        def product_name(product):
            return h(self.settings["products"].get(product, product) if self.zh else product)

        if len(products) > 1:
            jumps = "".join(f'<a href="#product-{k}">{product_name(k)}</a>' for k in products)
            body.append(f'<nav class="product-jumps" aria-label="{s("产品","Products")}">{jumps}</nav>')
        for book in self.books.values():
            if book["form"] == "index" and book["group"] == company:
                body.append(f'<p><a href="../{book["path"]}">{h(s(book["name"],book["title"]))} →</a></p>')
        for product, items in products.items():
            body.append(f'<section id="product-{product}" class="edition-product"><h2>{product_name(product)}</h2>{"".join(items)}</section>')
        return page(title, "".join(body), self.lang, route(self.lang, "evidence/"+company+".html"),
                    description=lead)

    def evidence(self, r):
        if r["form"] == "index":
            return ""
        parts = []
        for slug, point in r["findings"].items():
            record = self.graph["findings"][r["id"]+"/"+slug]
            versions = {}
            for ref in record["spans"]:
                span = self.graph["spans"][ref]
                label = span["article"]
                if not label or label.startswith(("(", "（")):
                    label = (label+" " if label else "")+"文本起点 "+str(span["start"])
                versions.setdefault(span["version"], []).append(label)
            items = "".join(f'<li><code>{h(k)}</code>　{h("、".join(dict.fromkeys(v)))}</li>'
                            for k,v in versions.items())
            names = "、".join(h(q.split(".")[-1]) for q in record["proofs"])
            parts.append(f'<details><summary>{h(point["section"])}</summary><ul>{items}</ul>'
                         f'<p>关联定理　<code>{names}</code></p><a href="#claim-{h(slug)}">定位正文</a></details>')
        return ('<section class="proof-map" id="evidence"><h2>按论点核对证据</h2>'
                '<p>展开查看该节所用的版本、条号或文本起点及相关定理。这里只列出已经关联的论证。'
                '多项局部证明能否合并，仍取决于各自的适用条件。</p>'+''.join(parts)+'</section>')

    def project(self, name, html):
        s = self.t
        kind = name.split("/")[0].split(".")[0]
        if kind == "studies":
            key = name.split("/")[-1][:-5]
            kind = {"topic":"reports","index":"companies"}.get(self.books[key]["form"],"companies")
        if kind in {"research","reproduce","rules","sources","guide"}:
            kind = "method"
        if kind in {"versions", "evidence"}:
            kind = "companies"
        nav = ""
        for target, cn, en in NAV:
            selected = ' aria-current="page"' if target == kind else ''
            nav += f'<a href="{link(name,target+".html")}"{selected}>{s(cn,en)}</a>'
        head, rest = html.split("</header>",1)
        head = re.sub(r'(<nav[^>]*>).*?(?=<a class="language-switch")',lambda m:m[1]+nav,head,flags=re.S)
        prefix, main = rest.split('<main class="shell" id="content">',1)
        body, foot = main.split('</main>',1)
        if name == 'index.html':
            body = self.home()
            title = s("从现实争议读懂企业协议", "Real disputes and enterprise terms")
            description = s("从退票、房产中介索赔和直播解约争议出发，用 Lean 4 核对企业协议、反例和修订方案。",
                            "Explore ticket refunds, brokerage claims and streaming contracts through court records and Lean 4 proofs.")
            head = re.sub(r'<meta name="description" content="[^"]*">',
                          f'<meta name="description" content="{h(description)}">', head)
            head = re.sub(r'<title>.*?</title>',f'<title>{title} · Lean4Terms</title>',head)
        elif name in ('companies.html','reports.html','discoveries.html'):
            archive = ""
            if kind != 'discoveries':
                entries, label = ((reading.COMPANIES,"name") if kind == "companies" else (reading.REPORTS,"tag"))
                links = "".join(f'<a href="{kind}/{entry["slug"]}.html">{h(entry[self.lang][label])}</a>'
                                for entry in entries)
                if kind == "companies":
                    links += f'<a href="versions.html">{s("微软奖励计划 · 版本对照","Microsoft Rewards · Edition comparison")}</a>'
                archive = ('<details class="backlist"><summary>'+s("早期研究","Earlier studies")+
                           '</summary><nav class="more-tools">'+links+'</nav></details>')
            page_title = {"companies":s("企业研究","Companies"), "reports":s("专题研究","Comparative studies"),
                          "discoveries":s("报告检索","Search reports")}[kind]
            head = re.sub(r'<title>.*?</title>',f'<title>{page_title} · Lean4Terms</title>',head)
            body = self.directory(kind) + (self.evidence_directory() if kind == "companies" else "") + archive
        elif name == "method.html":
            groups = [
                (s("原文与条款", "Sources"), [
                    (REPO_URL + "/blob/main/docs/research-method.md", s("选题与司法案例核对", "Evaluating court evidence (Chinese)")),
                    ("companies.html#evidence", s("协议与证明索引", "Agreements and proofs")),
                    ("sources.html", s("来源与短引", "Source excerpts")),
                    ("china-platforms.html", s("中国大陆平台研究", "Mainland China studies"))]),
                (s("证明与复算", "Verification"), [
                    ("cases.html", s("早期研究索引", "Early study index")),
                    ("reproduce.html", s("复算方法", "Reproduce results")),
                    ("findings.html", s("登记与复核范围", "Registry and scope"))]),
                (s("研究协作", "Collaboration"), [
                    ("progress.html", s("研究进展", "Progress")),
                    ("contribute.html", s("参与贡献", "Contribute"))])]
            body += f'<section class="method-resources" id="next"><h2>{s("查证与复算","Sources and reproduction")}</h2><div>'
            for label, items in groups:
                links = "".join(f'<a href="{url}">{h(text)}</a>' for url,text in items)
                body += f'<div><h3>{label}</h3>{links}</div>'
            body += '</div></section>'
        elif name.startswith(("companies/","reports/","research/")):
            key = name.split("/")[-1][:-5]
            related = self.settings["archive"].get(key)
            if related:
                r = self.books[related]
                body = (f'<aside class="later">{s("相关研究","Related study")}　<a href="{link(name,r["path"])}">'
                        f'{h(s(r["name"],r["title"]))} →</a></aside>')+body
        foot = re.sub(r'<nav .*?</nav>', f'<nav><a href="{link(name,"changes.html")}">{s("修订记录","Corrections")}</a>'
                      f'<a href="{REPO_URL}">GitHub ↗</a></nav>', foot, flags=re.S)
        return head+'</header>'+prefix+'<main class="shell" id="content">'+body+'</main>'+foot


def moved(lang, old, target):
    """Old bookmarks work offline. Without JS, keep an explicit link to the same destination."""
    zh = lang == "zh-CN"
    title = "研究方法" if zh else "Research method"
    anchors = ("start", "worked", "glossary", "limits", "next") if old == "guide.html" else ()
    markers = "".join(f'<span id="{k}"></span>' for k in anchors)
    content = (f'<section class="issue-intro">{markers}<h1>{title}</h1>'
               f'<a data-moved href="{target}">{"前往研究方法" if zh else "Go to the method page"} →</a></section>')
    html = page(title, content, lang, route(lang, old))
    return html.replace('/'+old+'"', '/method.html"').replace('</head>', '<meta name="robots" content="noindex"></head>')


def render(pages):
    books = load()
    graph = trace_reports.resolve(books)
    companies = company_index.build(graph)
    for lang in LOCALES:
        ed = Edition(books,lang,graph,companies)
        for company in companies:
            dest = route(lang, "evidence/" + company + ".html")
            require(dest not in pages, dest)
            pages[dest] = ed.company_evidence(company)
        pages[route(lang, "guide.html")] = moved(lang, "guide.html", "method.html")
        pages[route(lang, "research.html")] = moved(lang, "research.html", "method.html#experiments")
        dest = route(lang,"discoveries.html")
        require(dest not in pages, dest)
        pages[dest] = page(ed.t("报告检索","Search reports"),"",lang,dest)
        for r in books.values():
            dest = route(lang,r["path"])
            require(dest not in pages,dest)
            pages[dest] = ed.report(r)
        for path, html in pages.items():
            if path.endswith(".html") and path.startswith("zh-CN/") == ed.zh:
                pages[path] = ed.project(path.removeprefix("zh-CN/"), html)
    for ext, name in [("js","app"),("css","style")]:
        pages["assets/"+name+"."+ext] += "\n" + (ROOT/"web"/("journal."+ext)).read_text(encoding="utf-8")
    return pages
