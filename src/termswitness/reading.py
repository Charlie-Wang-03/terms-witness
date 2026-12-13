"""Reader-facing reports and indexes built from the six-agreement study."""
import json
import re

from . import site
from .corpus import ROOT, load_versions
from .site import h, link, page, route, safe_url, source_name, t

STUDY = ROOT / "research/phase2"


def read(path):
    return path.read_text(encoding="utf-8")


BOOK = json.loads(read(ROOT / "web/study.json"))
REPORTS = BOOK["reports"]
DATA = json.loads(read(STUDY / "rules.json"))
RULES = {r["id"]: r for r in DATA["rules"]}
QUESTIONS = {q["id"]: q for q in json.loads(read(STUDY / "questions.json"))}
SECTIONS = {qid: r for r in REPORTS for qid in r["questions"]}
BRANDS = {"A": ("Apple", "Apple"), "T": ("淘宝", "Taobao"), "D": ("抖音", "Douyin"),
          "M": ("微软", "Microsoft"), "P": ("微软", "Microsoft"), "W": ("微信", "WeChat")}
SUPPORT = {
    "Q08": "https://support.apple.com/guide/tvapp/subscribe-to-and-buy-content-atvb8e391f3b/1.0/web/1.0",
    "Q09": "https://support.apple.com/en-us/102652",
}
# Keep the original Chinese narrative, including its limits, alongside the translations.
CHAPTERS = dict(re.findall(r"^### [^\n]+（(Q\d+)）\n(.*?)(?=^##|\Z)",
                           read(STUDY / "README.md"), re.M | re.S))
LEAN = dict(re.findall(r"^namespace (\w+)\n(.*?)^end \1$",
                       read(STUDY / "Interactions.lean"), re.M | re.S))


def chinese_story(qid):
    blocks = []
    for paragraph in CHAPTERS[qid].strip().split("\n\n"):
        if paragraph.startswith("|"):
            lines = paragraph.splitlines()
            rows = []
            for i, row in enumerate(lines):
                if i == 1:
                    continue
                tag = "td" if i else "th"
                cells = "".join(f"<{tag}>{h(c.strip())}</{tag}>" for c in row.strip("|").split("|"))
                rows.append(f"<tr>{cells}</tr>")
            blocks.append('<div class="reading-table"><table>' + "".join(rows) + '</table></div>')
        else:
            text = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", h(paragraph))
            text = re.sub(r"\[([^]]+)\]\((https://[^)]+)\)",
                          lambda m: f'<a href="{safe_url(m[2])}">{m[1]} ↗</a>', text)
            blocks.append(f'<p>{text}</p>')
    return "".join(blocks)


class Reader:
    def __init__(self, locale):
        self.locale = locale
        versions = {v["id"]: v for v in load_versions() + site.CHINA_EVIDENCE["source_versions"]}
        self.versions = {k: versions[vid] for k, vid in DATA["version_ids"].items()}
        self.copy = QUESTIONS if locale == "zh-CN" else BOOK["en"]["questions"]

    def say(self, zh, en):
        return h(zh if self.locale == "zh-CN" else en)

    def href(self, name, anchor=None):
        return link(self.path, route(self.locale, name + ".html"), anchor)

    def question_link(self, qid):
        if qid in SECTIONS:
            return self.href("reports/" + SECTIONS[qid]["slug"], qid)
        return self.href("cases", qid)

    def brands(self, qid):
        values = [self.say(*BRANDS[r[0]]) for r in QUESTIONS[qid]["rules"]]
        return " · ".join(dict.fromkeys(values))

    def rule_text(self, rid):
        return BOOK[self.locale]["rules"][rid]

    def article(self, rid):
        article = RULES[rid]["article"]
        if self.locale == "en":
            article = article.translate(str.maketrans("一二三四七（）", "12347()"))
        return h(article)

    def report_card(self, report, number):
        data = report[self.locale]
        sl = report["slug"]
        count = len(report["questions"])
        return (
            f'<a class="issue" href="{self.href("reports/" + sl)}">'
            f'<div class="issue-top"><span>№ {number:02d}</span>'
            f'<span>{count} {self.say("个问题", "questions")} ↗</span></div>'
            f'<h3>{h(data["title"])}</h3><p>{h(data["lead"])}</p></a>'
        )

    def home(self, path, counts, versions, findings):
        self.path = path
        lead = REPORTS[0][self.locale]
        say = self.say
        cards = site.all_case_cards(self.locale, path, findings, {v["id"]: v for v in versions})
        metrics = "".join(site.metric(n, label) for n, label in (
            (len(self.versions), t(self.locale, "metric_sources")),
            (len(RULES), say("条款解读", "Rule notes")),
            (len(QUESTIONS), say("专题问题", "Study questions")),
            (counts["cases"], t(self.locale, "metric_cases")),
        ))
        issues = "".join(self.report_card(r, i) for i, r in enumerate(REPORTS, 1))
        title = h(lead["title"]).replace("，", "，<br>").replace("sent. ", "sent.<br>")
        body = f"""
        <section class="cover">
          <div class="cover-copy">
            <p class="overline">{say("公众报告", "Public report")} &nbsp; / &nbsp; 01
            <span>{say("通知与补救", "Notices and remedies")}</span></p>
            <h1>{title}</h1><p class="standfirst">{h(lead["lead"])}</p>
            <div class="actions"><a class="read-on" href="{self.href("reports/notices")}">
            {say("阅读专题", "Read the report")} <span>→</span></a>
            <a href="{self.href("cases")}">{say("浏览问题库", "Browse questions")} ↗</a></div>
          </div>
          <img src="{link(path, 'assets/cover.svg')}" alt="" width="620" height="420">
        </section>
        <section class="shelf"><div class="spread">
        <h2>{say("深读协议", "In-depth reports")}</h2>
        <a href="{self.href("reports")}">{say("全部专题", "All reports")} →</a></div>
        <div class="issues">{issues}</div></section>
        <section class="shelf"><div class="spread"><h2>{say("从一个问题开始", "Start with a question")}</h2>
        <a href="{self.href("cases")}">{say("全部问题", "Question library")} →</a></div>
        {self.picks(["Q05", "Q13", "Q09", "Q07"])}</section>
        <div class="spread"><h2>{say("基础案例", "Original case studies")}</h2>
        <a href="{self.href("guide")}">{say("第一次阅读？", "New here?")} →</a></div>
        <div class="case-list originals">{cards}</div>
        <section class="shelf"><div class="spread"><h2>{say("关于条款见证", "About TermsWitness")}</h2>
        <a href="{self.href("method")}">{say("研究方法", "Our method")} →</a></div>
        <p class="standfirst">{say("我们把企业用户协议放进具体的生活场景，逐条核对原文，再改变一个条件，看结论会不会跟着变。所有案例均为研究草稿，仍待独立复核。", "We read consumer agreements through everyday examples, trace the clauses and change one fact at a time. All cases are research drafts awaiting independent review.")}</p>
        <dl class="metrics">{metrics}</dl></section>"""
        return page(lead["title"], body, self.locale, path, "home", lead["lead"])

    def picks(self, ids):
        return '<div class="picks">' + "".join(
            f'<a href="{self.question_link(qid)}"><span>{self.brands(qid)}</span>'
            f'<strong>{h(self.copy[qid]["question"])}</strong><b>→</b></a>' for qid in ids
        ) + '</div>'

    def reports(self):
        self.path = route(self.locale, "reports.html")
        say = self.say
        title = say("公众报告", "Public reports")
        body = f"""<header class="page-intro"><p class="eyebrow">TermsWitness</p>
        <h1>{title}</h1><p class="lede">{say("从六份企业协议中挑出值得追问的场景。先看例子，再试着改变条件，最后查阅原文和推理。", "Everyday dilemmas drawn from six agreements. Follow a scenario, change a condition, then inspect the clauses and reasoning.")}</p></header>"""
        for i, report in enumerate(REPORTS, 1):
            body += ('<section class="issue-line">' + self.report_card(report, i)
                     + self.picks(report["questions"]) + '</section>')
        return page(title, body, self.locale, self.path, "reports")

    def filters(self, items, questions):
        say = self.say
        opts = {self.say(*v): self.say(*v) for v in BRANDS.values()} if questions else {
            k: h(source_name(self.locale, v)) for k, v in self.versions.items()}
        options = "".join(f'<option value="{k}">{v}</option>' for k, v in opts.items())
        stage = (f'<label>{say("深度", "Format")}<select data-level>'
                 f'<option value="">{say("全部", "All")}</option>'
                 f'<option value="long">{say("深度分析", "In depth")}</option>'
                 f'<option value="short">{say("初步解读", "Short notes")}</option></select></label>'
                 if questions else "")
        return f"""<div data-library>
        <div class="lookup" data-js hidden>
        <label>{say("关键词", "Keyword")}<input type="search" data-words
          placeholder="{say('搜索账号、备份、订阅…', 'Search accounts, backups, trials…')}"></label>
        <label>{say("平台", "Service") if questions else say("协议", "Agreement")}
        <select data-owner><option value="">{say("全部", "All")}</option>{options}</select></label>
        {stage}<button type="button" data-reset>{say("重置", "Reset")}</button></div>
        <div class="result-line" role="status"><strong data-total>{len(items)}</strong>
        {say("条结果", "results")} <span hidden data-none>{say("请换个关键词，或重置筛选。", "Try a different keyword or reset the filters.")}</span></div>
        {"".join(items)}</div>"""

    def rule_links(self, qid):
        labels = []
        for rid in QUESTIONS[qid]["rules"]:
            name = source_name(self.locale, self.versions[rid[0]])
            labels.append(f'<a class="rule-link" href="{self.href("rules", rid)}">'
                          f'<strong>{h(name)} · {self.article(rid)} ↗</strong>'
                          f'<span>{h(self.rule_text(rid))}</span></a>')
        return "".join(labels)

    def questions(self, path, findings, versions):
        self.path = path
        say = self.say
        items = []
        for qid, q in self.copy.items():
            long = qid in SECTIONS
            owners = self.brands(qid)
            stage = say("深度分析", "In depth") if long else say("初步解读", "Short note")
            title = h(q["question"])
            if long:
                title = f'<a href="{self.question_link(qid)}">{title} →</a>'
            items.append(f"""<article class="entry" id="{qid}" data-entry
                data-owner="{owners}" data-level="{"long" if long else "short"}">
                <div class="kicker">{owners} &nbsp; / &nbsp; {stage}</div>
                <h2>{title}</h2><p>{h(q["analysis"])}</p>
                <details><summary>{say("查看条款与待核实事项", "Clauses and open questions")}</summary>
                <p>{h(q["follow_up"])}</p><div class="references">{self.rule_links(qid)}</div>
                </details></article>""")
        cards = site.all_case_cards(self.locale, path, findings, {v["id"]: v for v in versions})
        body = (site.intro(self.locale, "cases_eyebrow", "cases_title", "cases_lede")
                + f'<a href="#originals">{say("另读基础案例", "See original cases separately")} ↓</a>'
                + self.filters(items, True)
                + f'<h2 id="originals">{say("基础案例", "Original cases")}</h2>'
                + f'<div class="case-list originals">{cards}</div>')
        return page(t(self.locale, "cases_title"), body, self.locale, path, "cases")

    def rules(self):
        self.path = route(self.locale, "rules.html")
        say = self.say
        title = say("条款索引", "Rule index")
        items = []
        for rid, r in RULES.items():
            key = rid[0]
            v = self.versions[key]
            related = [qid for qid, q in QUESTIONS.items() if rid in q["rules"]]
            links = "".join(f'<a href="{self.question_link(q)}">{h(self.copy[q]["question"])} →</a>'
                            for q in related)
            items.append(f"""<article id="{rid}" data-entry data-owner="{key}" class="entry rule">
            <div class="kicker">{h(source_name(self.locale, v))} · {self.article(rid)}</div>
            <p>{h(self.rule_text(rid))}</p><div class="references">{links}</div>
            <details><summary>{say("核对出处", "Check source")}</summary>
            <a href="{safe_url(v["official_url"])}">{say("官方协议", "Official terms")} ↗</a> ·
            <a href="{self.href("sources", site.source_anchor(v["id"]))}">{say("版本与节选", "Version and excerpts")}</a>
            <p>{say("留存日期", "Captured")} {h(v["observed_at"][:10])} ·
            {say("规范化原文字位", "Normalized character range")} [{r["start"]}, {r["end"]})</p>
            <code>{h(r["span_sha256"])}</code></details></article>""")
        body = f"""<header class="page-intro"><p class="eyebrow">{say("研究资料", "Research notes")}</p>
        <h1>{title}</h1><p class="lede">{say("按协议查找我们对条款的解读。同一段原文可以包含多条规则。以下是项目释义，查阅原文请使用每条下方的出处链接。", "Find our reading of each rule. One passage can contain several rules. These notes are paraphrases. Use each source link for the original terms.")}</p>
        <a href="{self.href("sources")}">{say("查阅原文短引", "Read selected excerpts")} →</a></header>"""
        return page(title, body + self.filters(items, False), self.locale, self.path, "rules")

    def exercise(self, slug):
        say = self.say
        name, premise, choices = {
            "notices": (
                say("换个渠道，会发生什么？", "Change the delivery route"),
                say("微软存储和 OneDrive 都已超额。用户仍未清理或回复。", "Both storage limits are exceeded. The user has neither fixed the problem nor responded."),
                [
                    (say("只发到停收邮箱", "Blocked inbox only"), say("如果邮件被挡住，只有按发出计算的解释会触发后续处置。要求实际收到，就还缺一份送达证据。", "If the email is blocked, only a dispatch-based reading triggers further action. The receipt test still lacks evidence.")),
                    (say("另有短信送达", "SMS received"), say("用户已经通过另一渠道收到通知。按发出和按收到计算的结果相同，但平台仍有选择权。", "The text message establishes receipt. Both tests are met. Further action is still discretionary.")),
                    (say("停收前已收到", "Earlier receipt"), say("如果先前收到的通知确实针对本次超额，邮箱后来停收不会抹去该次收悉记录。", "A valid earlier warning for this overage still counts even if the inbox later stopped receiving mail.")),
                ]),
            "deadlines": (
                say("两年的起点，会差多久？", "Which date starts the clock?"),
                say("假设最后登录在第 0 月，订阅在第 36 月到期。没有其他保护条件。", "Last login at month 0. Subscription expires at month 36. No other protection applies."),
                [
                    (say("第 37 月", "Month 37"), say("从最后登录算，期限已过。从订阅结束算，还剩 23 个月。", "The last-login deadline has passed. Counting from expiry leaves 23 months.")),
                    (say("第 60 月刚过", "Just after month 60"), say("若用户始终没再登录，两种算法此时都已到期。", "Without a later login, both deadlines have now passed.")),
                    (say("第 50 月再登录", "Login at month 50"), say("假如账号仍可登录，两种算法的下一次截止点都移到第 74 月。", "If sign-in is still possible, the next deadline in both readings moves to month 74.")),
                ]),
            "licenses": (
                say("谁为家庭购买付款？", "Who pays for a family purchase?"),
                say("成年成员购买价格为 100 的共享内容。只考虑成员余额和组织者支付这两种来源。", "An adult member buys an eligible item for 100. Only member credit and the organizer’s payment method are available."),
                [
                    (say("余额 30", "30 in credit"), say("组织者支付 70，收到票据。成员离开家庭时，组织者仍可能失去访问权。", "The organizer pays 70 and gets a receipt. Access could still end when the member leaves.")),
                    (say("余额 100", "100 in credit"), say("余额足额，组织者无需付款。仍须另看家庭关系和许可，才能判断日后能否访问。", "The member covers the price. Future access still depends on sharing and licenses.")),
                    (say("另有独立许可", "Separate license"), say("余额仍为 30，组织者仍支付 70。已有独立许可时，成员离开不会单独切断这条访问路径。", "With 30 in credit the organizer still pays 70. A separate license preserves that independent access route.")),
                ]),
        }[slug]
        rows = "".join(f'<details{" open" if i == 0 else ""}><summary>{label}</summary>'
                       f'<p>{result}</p></details>' for i, (label, result) in enumerate(choices))
        return f'<aside class="try"><h2>{name}</h2><p>{premise}</p>{rows}</aside>'

    def chapter(self, qid):
        q = self.copy[qid]
        say = self.say
        model = QUESTIONS[qid]["model"]
        if self.locale == "zh-CN":
            story = chinese_story(qid)
        else:
            story = "".join(f"<p>{h(p)}</p>" for p in q["story"])
            if qid in SUPPORT:
                story += f'<p><a href="{safe_url(SUPPORT[qid])}">Apple’s additional guidance ↗</a></p>'
        sources = dict.fromkeys(r[0] for r in QUESTIONS[qid]["rules"])
        originals = " ".join(f'<a href="{safe_url(self.versions[k]["official_url"])}">'
                             f'{h(source_name(self.locale, self.versions[k]))} ↗</a>' for k in sources)
        return f"""<section class="chapter" id="{qid}">
          <div class="kicker">{self.brands(qid)}</div><h2>{h(q["question"])}</h2>
          {story}
          <p class="open-check"><strong>{say("还需核实", "What to check")}</strong> {h(q["follow_up"])}</p>
          <details><summary>{say("对照条款与原文", "Compare clauses and original terms")}</summary>
          <p>{say("下列链接指向本项目的条款解读。", "These links open our rule notes.")}</p>
          <div class="references">{self.rule_links(qid)}</div>
          <p>{say("官方原文", "Official terms")}</p><div class="references">{originals}</div></details>
          <details><summary>{say("查看推理与证明", "Inspect reasoning and proof")}</summary>
          <p>{h(q["analysis"])}</p><p>{say("以下推理只检验列明的假设。展开的代码来自本案例的 Lean 证明。", "The proof only tests the stated assumptions. This is the Lean source for this scenario.")}</p>
          <pre tabindex="0"><code>{h(LEAN[model].strip())}</code></pre>
          <a href="{self.href("reproduce")}">{say("如何复核", "How to reproduce")} →</a></details>
        </section>"""

    def report(self, report, number):
        slug = report["slug"]
        self.path = route(self.locale, "reports/" + slug + ".html")
        say = self.say
        data = report[self.locale]
        contents = "".join(f'<a data-toc-link href="#{qid}">{h(self.copy[qid]["question"])}</a>'
                           for qid in report["questions"])
        body = f"""<header class="article-header">
        <a href="{self.href("reports")}">← {say("公众报告", "All reports")} &nbsp; / &nbsp; {number:02d}</a>
        <h1>{h(data["title"])}</h1><p class="lede">{h(data["lead"])}</p>
        <p class="small-note">{say("研究草稿 · 依据 2026 年 12 月 11 日留存版本。以下为假设场景，仍待独立复核。", "Research draft · Based on the 11 December 2026 captures. Hypothetical cases pending independent review.")}</p></header>
        <div class="reader-layout"><aside class="reader-toc"><strong>{say("本篇目录", "In this report")}</strong>
        <nav>{contents}</nav></aside><article class="article-body longform">
        {self.exercise(slug)}{"".join(self.chapter(qid) for qid in report["questions"])}
        <a class="read-on" href="{self.href("cases")}">{say("继续浏览问题", "Explore questions")} →</a>
        </article></div>"""
        return page(data["title"], body, self.locale, self.path, "reports", data["lead"])


def pages(locale, counts, versions, findings):
    reader = Reader(locale)
    if set(BOOK[locale]["rules"]) != RULES.keys() or BOOK["en"]["questions"].keys() != QUESTIONS.keys():
        raise ValueError("Study translations do not match the research records")
    modeled = {qid for qid, q in QUESTIONS.items() if "model" in q}
    if modeled != SECTIONS.keys() or CHAPTERS.keys() != modeled:
        raise ValueError("Report chapters differ from modeled questions")
    result = {}
    for name, html in [
        ("index", reader.home(route(locale, "index.html"), counts, versions, findings)),
        ("cases", reader.questions(route(locale, "cases.html"), findings, versions)),
        ("reports", reader.reports()), ("rules", reader.rules()),
    ]:
        result[route(locale, name + ".html")] = html
    for i, report in enumerate(REPORTS, 1):
        result[route(locale, "reports/" + report["slug"] + ".html")] = reader.report(report, i)
    return result
