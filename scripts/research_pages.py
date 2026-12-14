"""Reader projections. Every research topic has one destination in each language."""
import re

from lean4terms import reading, studies
from lean4terms.site import ROOT, REPO_URL, LOCALES, link, route, h, page, safe_url
from lean4terms.studies import require
from scripts import longform, methods


PRODUCTS = {c["slug"]: (c["zh-CN"]["name"], c["en"]["name"]) for c in reading.COMPANIES}
PRODUCTS.update(Baidu=("百度", "Baidu"), Bilibili=("哔哩哔哩", "Bilibili"),
                Dropbox=("Dropbox", "Dropbox"), Google=("Google", "Google"),
                Meituan=("美团", "Meituan"), Pinduoduo=("拼多多", "Pinduoduo"),
                Amazon=("Amazon", "Amazon"), Facebook=("Facebook", "Facebook"))
REPO = REPO_URL + "/blob/main/"


def destination(row):
    return "research/" + row["id"] + ".html"


def stat(value, label):
    return f'<div><strong>{h(value)}</strong><span>{h(label)}</span></div>'


def example(model, key, name, review):
    """Identify an existing Lean example by facts or outcome rather than list order."""
    def fits(sample):
        row = sample["priority"]
        if key.startswith("decision."):
            return row["targetBefore"] and row["decisionBefore"] == "Scoped.Decision." + key.split(".")[1]
        return key in sample["input"]
    hits = [s for s in model["samples"] if fits(s)]
    require(len(hits) == 1, "Ambiguous or missing example " + key)
    return hits[0], name, review


class Reader:
    def __init__(self, lang, entries, counts, results, audit):
        self.lang, self.entries, self.counts = lang, entries, counts
        self.results, self.audit = results, audit

    def say(self, zh, en):
        return zh if self.lang == "zh-CN" else en

    def labels(self, entry):
        return " · ".join(h(self.say(*PRODUCTS[k])) for k in entry["products"])

    def listing(self, path, entries):
        return '<div class="papers">' + "".join(
            f'<a href="{link(path, route(self.lang, destination(row)))}">'
            f'<span>{h(row[self.lang]["tag"])}</span><strong>{h(row[self.lang]["title"])}</strong>'
            f'<small>{self.labels(row)}</small><b aria-hidden="true">↗</b></a>'
            for row in entries) + '</div>'

    def overview(self):
        s = self.say
        n = self.counts
        return ('<div class="study-numbers">' + stat(n["catalog"], s("主目录文档版本", "Catalog editions"))
                + stat(n["objects"], s("独立 Lean 协议", "Standalone agreements"))
                + stat(n["questions"], s("早期研究问题", "Reader studies"))
                + stat(n["modeled"], s("读本中已有模型", "Modeled reader studies")) + '</div>'
                + f'<p class="small-note">{s("盲测样本单列。各栏统计口径不同，不能相加或换算成条款覆盖率。", "Holdouts are tracked separately. These counts overlap and cannot measure clause coverage.")}</p>')

    def directory(self):
        path = route(self.lang, "method.html")
        title = self.say("研究方法", "Research method")
        links = "".join(f'<a href="{h(link(path,route(self.lang,destination(row))))}">{h(row[self.lang]["tag"])}</a>'
                        for row in self.entries)
        body = methods.lesson(self.say, f'<nav class="more-tools">{links}</nav>')
        return page(title, body, self.lang, path, "method")

    def samples(self):
        s = self.say
        j, e = self.results["Jianying"], self.results["Epic"]
        cases = [
            example(j, "decision.right", s("剪映 · 会员条款单独优先","Jianying · Membership prevails"),
                    s("两种修订都没有冲突，保留的规则相反。", "Both edits clear the conflict. They preserve opposite rules.")),
            example(j, "decision.competing", s("剪映 · 双方都声称优先","Jianying · Competing priority"),
                    s("双方都主张优先时，本实验选择保留有限许可。这是编辑选择。","On a tie the experiment favors the limited permission. This is an editorial choice.")),
            example(j, "decision.unknown", s("剪映 · 优先依据未知","Jianying · Missing priority evidence"),
                    s("尊重优先关系的方案保留争议，等待核对。","The priority-aware edit defers the dispute until the missing evidence is available.")),
            example(j, "mixed := Lean4Terms.Truth.yes", s("剪映 · 混用个人素材","Jianying · Mixed assets"),
                    s("直接许可与素材协议第 3.5 条相撞。只免除禁止也会误删原有限制。","A new permission conflicts with asset clause 3.5. A label-only waiver also removes an unaffected ban.")),
            example(e, "bannedOrViolated := Lean4Terms.Truth.yes", s("Epic · 封禁或违约","Epic · Product ban or violation"),
                    s("标签无法单独证明退款资格。直接赋予资格与产品排除条款冲突。","A label alone cannot establish eligibility. Direct eligibility conflicts with the product exclusion.")),
            example(e, "abuseClear := Lean4Terms.Truth.unknown", s("Epic · 滥用认定未明","Epic · Uncertain abuse assessment"),
                    s("未知不等于否定。精确例外暂不触发。","Unknown evidence stays unknown. The precise waiver does not activate."))]
        return cases

    def comparison(self, sample, caption, note, idx):
        s = self.say
        labels = {"yes": s("生效","Active"), "no": s("不生效","Inactive"), "unknown": s("未知","Unknown")}
        def status(value):
            return labels[value.rsplit(".", 1)[1]]
        items = ""
        for key, label in [("broad",s("按标记直接赋权","Grant on label")), ("labelOnly",s("仅凭标记豁免","Waive on label")),
                           ("exact",s("精确例外","Exact waiver")), ("priority",s("保留优先结果","Respect priority"))]:
            result = sample[key]
            before = len(result["old"])
            now = len(result["new"])
            delta = s("新增","New") if result["introduced"] else (
                s("未改动","Unchanged") if not result["changed"] else s("已改动","Edited"))
            restriction = status(result["restrictionAfter"])
            if key == "broad" and result["changed"]:
                restriction = s("改为赋权","Replaced by grant")
            items += f"""<tr><th scope="row">{label}</th><td>{status(result['grantAfter'])}</td>
              <td>{restriction}</td><td>{before} → {now}</td><td>{delta}</td></tr>"""
        headers = [s("改写","Edit"), s("原许可或资格","Original grant"), s("原限制","Restriction"),
                   s("冲突对","Pairs"), s("变化","Change")]
        return f"""<details class="scenario" name="replay" {"open" if idx == 0 else ""}>
          <summary>{caption}</summary><p>{note}</p>
          <div class="compare-scroll" tabindex="0" role="region" aria-label="{caption}">
          <table><caption>{s("各项修订均从同一原始状态出发","Each edit starts from the same original state")}</caption>
          <thead><tr>{''.join(f'<th scope="col">{v}</th>' for v in headers)}</tr></thead>
          <tbody>{items}</tbody></table></div></details>"""

    def replay(self):
        s = self.say
        candidates = sum(len(r["candidates"]) for r in self.results.values())
        retained = sum(len(r["retained"]) for r in self.results.values())
        return f"""<section class="replay"><p class="overline">{s("Lean 实际输出", "Lean replay")}</p>
          <h2>{s("同一组事实，换一种改写", "Same facts, different edits")}</h2>
          <p>{s("展开一组已验证输入，比较逐对扫描的结果。剪映比较同一件作品的商用许可与禁止。Epic 比较同一笔自购付款的退款资格与排除，资格不保证实际退款。","Expand a verified input. Jianying compares commercial permission and a ban for the same work. Epic compares eligibility and exclusion for the same personal purchase. Eligibility does not guarantee payment.")}</p>
          {''.join(self.comparison(*case, i) for i, case in enumerate(self.samples()))}
          <p>{s("冲突对只统计同时明确生效的对立规则。零对可能意味着证据不足。表中原许可或资格仅指原正面条款。","Pairs count definite oppositions only. Zero can reflect missing evidence. Original grant refers only to the initial positive clause.")}</p>
          <div class="study-numbers">
          {stat(candidates,s("例外候选","Waivers tested"))}
          {stat(candidates-retained,s("误删限制","Lost protections"))}
          {stat(retained,s("保留方案","Retained waivers"))}
          {stat(len(self.audit["proofs"]),s("本次审计定理","Theorems audited"))}</div>
          <p>{s("每组从标记、范围、时间、使用限制和例外中选取条件。每个子集都能消掉目标对立。只有五组都保留时，才能对任意模型输入同时保证不新增冲突、不误删其他限制。保留优先结果是另一个策略，不计入例外候选。","Each template selects conditions on labels, scope, time, use and exceptions. Every subset clears the target. Only the full guard also avoids new pairs and protects unaffected rules on every modeled input. The priority policy is a separate strategy.")}</p>
          <p class="small-note">{s("展示的是选定输入。全称结论由模型中的定理支持，尚未证明自然语言修订与公式完全等价。","These are selected inputs. Universal results apply to the model. Equivalence to proposed prose remains open.")}</p></section>"""

    def sources(self, key):
        s = self.say
        items = []
        if key == "repair":
            docs = {v["edition"]: v["url"] for v in self.audit["bindings"].values()}
            labels = {"H": s("剪映素材许可","Jianying assets"), "F": s("剪映会员","Jianying membership"),
                      "K": s("Epic 通用条款 · 范围对照","Epic general terms · scope control"),
                      "E": s("Epic 退款政策","Epic refunds"), "L": s("Epic 商城许可","Epic Store license")}
            for alias, info in studies.load(ROOT / "research/repair/sources.json")["documents"].items():
                items.append((labels[alias], docs[info["version"]], info["version"]))
        elif key in ("holdout","transfer","reasoning"):
            trial = "holdout" if key == "holdout" else "transfer"
            for path, info in studies.load(ROOT / f"research/{trial}/sources.json").items():
                product = path.split("/")[1] if path.startswith("Meta/") else path.split("/")[0]
                items.append((s(*PRODUCTS[product]), info["url"], info["version"]))
        elif self.lang == "zh-CN":
            sources = {"discovery": ("B", "D"), "agreements": ("F", "B", "D"),
                       "semantics": ("H", "MI", "D")}
            reader = reading.Reader(self.lang, [])
            for alias in sources.get(key, ()):
                version = reader.versions[alias]
                items.append((reading.source_name(self.lang, version), version["official_url"],
                              "留存 " + version["observed_at"][:10]))
        if not items:
            return ""
        links = "".join(f'<li><a href="{safe_url(url)}">{h(label)} ↗</a> <code>{h(version)}</code></li>'
                        for label,url,version in items)
        return f'<details class="evidence"><summary>{s("官方来源与留存版本","Sources and editions")}</summary><ul>{links}</ul></details>'

    def paper(self, row):
        key, data, s = row["id"], row[self.lang], self.say
        path = route(self.lang, destination(row))
        title = data["title"]
        extras = ""
        if key == "agreements":
            extras = "".join(f'<a href="{REPO}research/inventory/{urlpart}.md">{label} ↗</a>'
                              for urlpart,label in [("agreements",s("豆包与抖音","Doubao and Douyin")),
                                                    ("editing-cloud",s("剪映与火山引擎","Jianying and Volcengine"))])
        if self.lang == "zh-CN":
            article = longform.research_text(key)
        else:
            article = (f'<section><h2>Inference</h2><p>{h(data["claim"])}</p>'
                       f'<h2>Change a premise</h2><p>{h(data["control"])}</p></section>')
        body = f"""<article class="paper">
          <header><a href="../method.html#experiments">← {s("方法与实验","Methods and experiments")}</a>
          <p class="overline">{h(data['tag'])}　/　{s("待独立语义复核","Awaiting independent review")}</p>
          <h1>{h(title)}</h1><p class="standfirst">{h(data['summary'])}</p>
          <p class="kicker">{self.labels(row)}</p></header>
          {article}
          {self.replay() if key == "repair" else ""}
          <section><h2>{s("核查依据","Trace the evidence")}</h2>
          <p>{s("结论限于所列版本和解释，不能认定实际违法或已有可利用漏洞。","Results concern the modeled editions and readings only. They establish no violation or confirmed vulnerability.")}</p>
          {self.sources(key)}
          <div class="journal-links"><a href="{REPO}{row['file']}">{s("完整中文研究","Full study in Chinese")} ↗</a>
          <a href="{REPO}{row['proof']}">{s("核验材料","Verification materials")} ↗</a>{extras}
          <a href="../reproduce.html">{s("本地复现","Reproduce")} →</a></div></section>
          <aside class="open-review"><h2>{s("尚待验证的前提","Assumptions for review")}</h2>
          <p>{h(data['review'])}</p>
          <a href="../contribute.html">{s("参与贡献","Contribute")} →</a></aside>
          </article>"""
        return page(title, body, self.lang, path, "research", data["summary"])

    def adapt(self, name, body):
        path, s = route(self.lang, name), self.say
        if self.lang == "zh-CN" and name in longform.PAGES:
            entries = [row for row in self.entries if name.removeprefix("companies/").removesuffix(".html") in row["products"]]
            related = (f'<details><summary>相关形式化研究</summary>{self.listing(path, entries)}</details>'
                       if entries else "")
            return longform.render(name, body, related)
        if name == "method.html":
            return self.directory()
        if name in {"progress.html","reproduce.html","cases.html"} or name.startswith("companies/"):
            insert = ""
            if name == "progress.html":
                insert = self.overview()
            elif name.startswith("companies/"):
                product = name.split("/")[-1].split(".")[0]
                entries = [r for r in self.entries if product in r["products"]]
                if entries:
                    heading = s("相关形式化研究","Related studies")
                    insert = f'<details class="research-index"><summary>{heading}</summary>{self.listing(path, entries)}</details>'
            elif name == "reproduce.html":
                insert = f'<p><code>uv run --frozen python scripts/publish_site.py</code> · {s("发布预览目录","Pages preview")} <code>public/</code></p>'
            href = link(path, route(self.lang,"method.html")) + "#experiments"
            if not insert and name.startswith("companies/"):
                return body
            insert += f'<p class="research-route"><a href="{href}">{s("查看方法与实验","Methods and experiments")} →</a></p>'
            main = body.index('<main ')
            pos = body.find('</header>', main, body.index('</main>'))
            if pos < 0:
                pos = body.index('</section>', main) + len('</section>')
            else:
                pos += len('</header>')
            body = body[:pos] + insert + body[pos:]
        return body


def render(pages, entries, counts, results, audit):
    pages["assets/style.css"] += "\n" + (ROOT / "web/research.css").read_text(encoding="utf-8")
    pages["assets/style.css"] += "\n" + (ROOT / "web/longform.css").read_text(encoding="utf-8")
    pages["assets/app.js"] += "\n" + (ROOT / "web/longform.js").read_text(encoding="utf-8")
    for lang in LOCALES:
        reader = Reader(lang, entries, counts, results, audit)
        for key in list(pages):
            if key.endswith(".html") and key.startswith("zh-CN/") == (lang == "zh-CN"):
                pages[key] = reader.adapt(key.removeprefix("zh-CN/"), pages[key])
        additions = {destination(row): reader.paper(row) for row in entries}
        for name, content in additions.items():
            path = route(lang, name)
            require(path not in pages, "Repeated route " + name)
            pages[path] = content
    return pages
