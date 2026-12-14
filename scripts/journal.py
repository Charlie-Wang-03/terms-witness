"""Static reading edition. Only catalogued manuscripts become pages."""
import posixpath
import re
from urllib.parse import urlsplit

from lean4terms import studies
from lean4terms.site import ROOT, REPO_URL, LOCALES, link, route, h, page, safe_url
from lean4terms.studies import require


def load():
    entries = studies.load(ROOT / "web/journal.json")
    books = studies.unique((r["id"], dict(r)) for r in entries)
    for key, r in books.items():
        require(re.fullmatch("[a-z-]+", key) and re.fullmatch(
            r"research/(inventory/[\w-]+|articles/[\w-]+/report)\.md", r["file"]), key)
        text = (ROOT / r["file"]).read_text(encoding="utf8")
        require(text.startswith("# "), key)
        r["name"], r["text"] = text[2:].split("\n", 1)
        r["path"] = "studies/" + key + ".html"
    require(len({r["file"] for r in books.values()}) == len(books), "Duplicate manuscript")
    return books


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


NAV = [("index", "首页", "Home"), ("discoveries", "重要发现", "Findings"),
       ("companies", "企业研究", "Companies"), ("reports", "专题研究", "Topics"),
       ("method", "研究方法", "Method"), ("contribute", "参与研究", "Contribute")]


class Edition:
    def __init__(self, books, lang):
        self.books = books
        self.lang = lang
        self.zh = lang == "zh-CN"

    def t(self, cn, en):
        return cn if self.zh else en

    def item(self, key, path):
        r = self.books[key]
        kind, tag, title, desc = (h(r[k]) for k in (("kind","label","name","claim") if self.zh
                                                      else ("type","service","title","summary")))
        url = link(path, r["path"])
        references = sorted(set(re.findall(r"\d{4}-\d{2}-\d{2}|\d+(?:\.\d+)+", r["text"])))
        terms = h(" ".join([r[k] for k in ("keywords","label","name","service","title","kind","type")] + references))
        return (f'<article class="entry" data-terms="{terms}"><div class="rubric">{kind}　/　{tag}</div>'
                f'<h3><a href="{url}">{title}</a></h3><p>{desc}</p></article>')

    def listing(self, keys, path):
        return '<div class="entries">' + "".join(self.item(k, path) for k in keys) + '</div>'

    def report(self, r):
        title = self.t(r["name"], r["title"])
        path = r["path"]
        kind = self.t(r["kind"], r["type"])
        tag = self.t(r["label"], r["service"])
        status = ""
        if self.zh:
            status = '<a class="review-link" href="#challenge">研究稿 · 查看复核问题与结论边界 ↓</a>'
        intro = (f'<header class="paper-head"><div class="rubric">{h(kind)}　/　{h(tag)}</div>'
                 f'<h1>{h(title)}</h1>{status}</header>')
        if self.zh:
            toc, article = Article(self.books, r).body()
            body = f"""<div class="paper-layout"><aside><details open><summary>本文目录</summary><nav>{toc}
              <a href="#challenge">复核与回应</a></nav></details></aside>
              <article class="manuscript">{article}
              <section id="challenge" class="challenge"><h2>复核与回应</h2><p>{h(r['review'])}</p>
              <p>研究稿。模型检验以文中解释为限，独立语义复核尚未完成。文中修订为研究建议，不代表企业已采纳。</p>
              <a href="../contribute.html#safety">提交公开依据或不同解释 →</a>　<a href="../changes.html">修订记录</a>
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
        r = self.books["account-cutoff"]
        head = s("欠费为零，<br>最后一笔账结清了吗？","Zero overdue.<br>Is the last bill settled?")
        claim = r["claim" if self.zh else "summary"]
        def account(n, text):
            return f'<div><strong>{n}</strong><span>{s("使用记录","Usage")}</span><b>¥0</b><span>{s("余额","Balance")}</span><b>¥0</b><span>{s("欠费","Overdue")}</span><em>{text}</em></div>'
        figure = f"""<figure class="ledger"><figcaption>{s('同一张账单，两种停用时刻','One statement, two stopping points')}</figcaption>
         {account(s("一次","1 use"),s("已全部出账","Fully billed"))}
         {account(s("两次","2 uses"),s("一笔未出账","One pending"))}
         <small>{s('假设每次使用 1 元，首笔已扣。第二次使用发生在出账后、扣款前。','Example at ¥1 per use. The first bill was paid. A second use can occur before that payment.')}</small></figure>"""
        return f"""<section class="opening"><div><div class="rubric">{s('独立发现　/　火山引擎 · 后付费','Finding　/　Volcengine')}</div>
          <h1>{head}</h1><p>{h(claim)}</p><a class="primary-read" href="{r['path']}">{s('读完整推导','Read the finding')}　→</a></div>{figure}</section>
          <section class="shelf"><h2>{s('近期研究','Latest research')}</h2>
          {self.listing(['bytedance','notice-opportunity','commercial-assets'],'index.html')}</section>
          <section class="shelf"><h2>{s('从一项反例开始','Explore a counterexample')}</h2>
          {self.listing(['volcengine-liability','creator-rights','content-governance'],'index.html')}</section>
          <p class="more-tools"><a href="discoveries.html">{s('检索全部研究','Browse findings')} →</a>
          <a href="research.html">{s('形式化研究与证明','Formal studies')}</a>
          <a href="cases.html">{s('问题检索','Question index')}</a></p>"""

    def directory(self, kind):
        s = self.t
        if kind == "companies":
            title = s("企业研究","Company studies")
            lead = s("先读企业综合报告，了解产品、主体和协议的联系。专项报告逐项检验修订后哪些权利会改变。","Trace contract relationships and test how a proposed change affects each right.")
            groups = [(s("字节跳动 · 企业综合报告与证据","ByteDance · Overview and evidence"), ["bytedance","agreements"]),
                      (s("企业专项报告","Focused studies"), ["commercial-assets","volcengine-liability","creator-rights","content-governance"]),
                      (s("独立发现","Individual findings"),["account-cutoff"])]
        elif kind == "reports":
            title = s("专题研究","Comparative studies")
            lead = s("同一个问题，在不同企业、不同版本中，哪些条件能比较，哪些不能？","Compare the same question under different terms and check where the analogy fails.")
            groups = [(s("通知、收悉与回应","Notice and response"),["notice-opportunity"]),
                      (s("内容授权与治理 · 字节跳动产品对照","Licensing and moderation · Within ByteDance"),["creator-rights","content-governance"]),
                      (s("计费与退出 · 火山引擎","Billing and exit · Volcengine"),["account-cutoff","volcengine-liability"])]
        else:
            title = s("重要发现","Research findings")
            lead = s("研究稿中的反例依赖特定解释。正文给出适用版本、相反解释与证明依据，独立语义复核尚未完成。","These are conditional research results. Each English summary links to a Chinese study with evidence and limits. Independent interpretation review remains open.")
            groups = [("",list(self.books))]
        search = ""
        if kind == "discoveries":
            search = f"""<div class="issue-filter" hidden><label>{s('按企业、主题、版本或条号查找','Search by company, topic, edition or clause')}
              <input type="search" placeholder="{s('例如　剪映 或 7.4','e.g. Douyin or 7.4')}"></label>
              <output aria-live="polite"></output></div>"""
        content = "".join(f'<section class="shelf">'+(f'<h2>{label}</h2>' if label else '')
                          +self.listing(keys,kind+".html")+'</section>' for label,keys in groups)
        return (f'<div class="issue-intro"><h1>{title}</h1><p>{lead}</p>{search}</div>' + content)

    def project(self, name, html):
        s = self.t
        kind = name.split("/")[0].split(".")[0]
        if kind == "studies":
            key = name.split("/")[-1][:-5]
            kind = {"notice-opportunity":"reports","account-cutoff":"discoveries"}.get(key,"companies")
        if kind in {"research","reproduce","rules","versions","sources","guide"}:
            kind = "method"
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
            title = s("企业条款形式化研究", "Formal research on enterprise terms")
            head = re.sub(r'<title>.*?</title>',f'<title>{title} · Lean4Terms</title>',head)
        elif name in ('companies.html','reports.html','discoveries.html'):
            archive = ""
            if kind != 'discoveries':
                old = body.split('</header>',1)[1]
                archive = ('<section class="shelf archive-list"><h2>'+s('早期读本与资料','Earlier editions and reference')+
                    '</h2><p>'+s('旧文保留原版本、条款注释和推演。相同议题的新研究见上方。','Earlier texts retain their original sources and model walkthroughs.')+'</p>'+old+'</section>')
            else:
                archive = f"""<section class="more-tools"><a href="findings.html">{s('原登记发现与审批范围','Original registry')}</a>
                <a href="cases.html">{s('查找既有推演与排除案例','Cases and controls')}</a>
                <a href="changes.html">{s('修订记录','Corrections')}</a></section>"""
            body = self.directory(kind)+archive
        elif name in ("method.html","contribute.html"):
            links = (["research","sources","reproduce","progress","cases"] if kind=="method"
                     else ["discoveries","review-guide","changes","contributors"])
            labels = (s(["形式研究","协议来源","复算","研究进展","问题检索"],["Studies","Sources","Reproduce","Progress","Cases"])
                      if kind=="method" else s(["选择研究","复核指南","修订记录","贡献者"],["Choose a study","Review guide","Changes","Contributors"]))
            body = '<nav class="more-tools">'+''.join(f'<a href="{k}.html">{v}</a>' for k,v in zip(links,labels))+'</nav>'+body
        elif name.startswith(("companies/","reports/","research/")):
            key = name.split("/")[-1][:-5]
            related = {"volcengine":"account-cutoff","notices":"notice-opportunity","jianying":"commercial-assets",
                       "douyin":"creator-rights","xigua":"content-governance","toutiao":"bytedance",
                       "doubao":"bytedance","doubao-feishu":"bytedance","accounts":"bytedance","bytedance":"bytedance",
                       "syndication":"creator-rights","licenses":"commercial-assets","agreements":"agreements"}.get(key)
            if related:
                r = self.books[related]
                body = (f'<aside class="later">{s("相关研究","Related study")}　<a href="{link(name,r["path"])}">'
                        f'{h(s(r["name"],r["title"]))} →</a></aside>')+body
        return head+'</header>'+prefix+'<main class="shell" id="content">'+body+'</main>'+foot


def render(pages):
    books = load()
    for lang in LOCALES:
        ed = Edition(books,lang)
        dest = route(lang,"discoveries.html")
        require(dest not in pages, dest)
        pages[dest] = page(ed.t("重要发现","Research findings"),"",lang,dest)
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
