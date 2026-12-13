"""Reader-facing reports and indexes built from the cross-agreement studies."""
import json
import re

from . import site
from .corpus import ROOT, load_versions, rule_source
from .site import h, link, page, route, safe_url, source_name, t

STUDY = ROOT / "research/phase2"


def read(path):
    return path.read_text(encoding="utf-8")


BOOK = json.loads(read(ROOT / "web/study.json"))
FEATURES = json.loads(read(ROOT / "web/features.json"))
COMPANIES = [dict(c, keys=list(c["keys"])) for c in FEATURES["companies"]]
REPORTS = FEATURES["reports"]
DATA = json.loads(read(STUDY / "rules.json"))
STORES = json.loads(read(STUDY / "store-versions.json"))
BYTEDANCE = (json.loads(read(STUDY / "bytedance-versions.json")) +
             json.loads(read(STUDY / "matrix-versions.json")))
RULES = {r["id"]: r for r in DATA["rules"]}
QUESTIONS = {q["id"]: q for q in json.loads(read(STUDY / "questions.json"))}
SECTIONS = {qid: r for r in REPORTS for qid in r["questions"]}
SUPPORT = {
    "Q08": "https://support.apple.com/guide/tvapp/subscribe-to-and-buy-content-atvb8e391f3b/1.0/web/1.0",
    "Q09": "https://support.apple.com/en-us/102652",
}
# Keep the original Chinese narrative, including its limits, alongside the translations.
CHAPTERS = dict(re.findall(r"^### [^\n]+（(Q\d+)）\n(.*?)(?=^##|\Z)",
                           "\n".join(read(STUDY / name) for name in
                                     ("README.md", "stores.md", "bytedance.md", "matrix.md")), re.M | re.S))
PROOF_TEXT = read(STUDY / "Interactions.lean")
LEAN = dict(re.findall(r"^namespace (\w+)\n(.*?)^end \1$",
                       PROOF_TEXT, re.M | re.S))
for name, proof in LEAN.items():
    if "belowTwoHours" in proof:
        LEAN[name] = re.search(r"^def belowTwoHours .*", PROOF_TEXT, re.M)[0] + "\n" + proof
    if "PriceNotice." in proof:
        clocks = LEAN["PriceNotice"].split("theorem witness")[0]
        LEAN[name] = "namespace PriceNotice\n" + clocks + "end PriceNotice\n\n" + proof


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
    def __init__(self, locale, findings):
        self.locale = locale
        self.originals = {
            f["id"]: (site.reader(locale, f, "reader_title"), site.case_path(locale, f),
                      f["agreement_version_ids"][0]) for f in findings
        }
        self.originals.update({
            k: (site.CHINA[locale]["cases"][k]["title"], site.china_path(locale, k),
                c["source_version_id"]) for k, c in site.CHINA_CASES.items()
        })
        versions = {v["id"]: v for v in load_versions() + site.CHINA_EVIDENCE["source_versions"]
                    + STORES + BYTEDANCE}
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

    def rule_text(self, rid):
        return BOOK[self.locale]["rules"][rid]

    def article(self, rid):
        article = RULES[rid]["article"]
        if self.locale == "en":
            article = article.translate(str.maketrans("一二三四七（）", "12347()"))
            for cn, en in (("续费附录", "Renewal appendix"), ("导语", "opening"),
                           ("末段", "last paragraph"), ("发布前", "before posting"),
                           ("相关设置", "controls")):
                article = article.replace(cn, en)
        return h(article)

    def company_for(self, key):
        return next(item for item in COMPANIES if key in item["keys"])

    def company_link(self, company):
        return self.href("companies/" + company["slug"])

    def company_names(self, qid, links=False):
        owners = dict.fromkeys(rule_source(r) for r in QUESTIONS[qid]["rules"])
        result = []
        for company in COMPANIES:
            if any(k in owners for k in company["keys"]):
                label = h(company[self.locale]["name"])
                if links:
                    label = f'<a href="{self.company_link(company)}">{label}</a>'
                result.append(label)
        return " · ".join(result)

    def home(self, path):
        self.path = path
        say = self.say
        title = say("读懂你点过的同意", "What did you agree to?")
        companies = "".join(
            f'<a href="{self.company_link(c)}"><strong>{h(c[self.locale]["name"])}</strong>'
            f'<span>{h(c[self.locale]["title"])}</span><b>→</b></a>' for c in COMPANIES)
        topics = "".join(
            f'<a href="{self.href("reports/" + r["slug"])}">'
            f'<strong>{h(r[self.locale]["tag"])}</strong>'
            f'<span>{h(r[self.locale]["title"])}</span><b>→</b></a>' for r in REPORTS)
        body = f"""
        <section class="cover">
          <div class="cover-copy">
            <p class="overline">{say("条款见证", "TermsWitness")} <span>{say("企业协议公众读本", "Consumer agreements")}</span></p>
            <h1>{say("点了“同意”，", "After you click")}<br>{say("然后呢？", "“I agree”")}</h1>
            <p class="standfirst">{say("换手机，聊天记录还在吗？替家人买的电影，以后谁能看？从你用的服务出发，或把几家公司的约定放在一起读。", "Will your chats follow you to a new phone? Who keeps the movie you paid for? Follow one service or compare how different agreements handle the same problem.")}</p>
            <div class="actions"><a class="read-on" href="{self.href("companies")}">{say("按企业读", "By company")} →</a>
            <a class="read-on secondary" href="{self.href("reports")}">{say("按专题读", "By topic")} →</a></div>
          </div>
          <img src="{link(path, 'assets/cover.svg')}" alt="" width="620" height="420">
        </section>
        <div class="directory-pair">
          <section><h2>{say("企业深读", "Company studies")}</h2>{companies}</section>
          <section><h2>{say("行业专题", "Across companies")}</h2>{topics}
          <a class="lookup-link" href="{self.href("cases")}">{say("已经有具体问题？搜索全部案例", "Have a question? Search the cases")} →</a></section>
        </div>
        <aside class="join-note"><h2>{say("一起找找遗漏的条件", "Help check a reading")}</h2>
        <p>{say("有时，一条短信就会改变我们对通知是否送达的判断。选一个你熟悉的场景，看看还有哪些可能。", "One text message can change a conclusion about notice. What else could change the outcome?")}</p>
        <a href="{self.href("review")}">{say("参与公众复核", "Review a question")} →</a></aside>"""
        return page(title, body, self.locale, path, "home")

    def reports(self):
        self.path = route(self.locale, "reports.html")
        say = self.say
        title = say("行业专题", "Across companies")
        body = f"""<header class="page-intro"><p class="eyebrow">{say("按专题读", "By topic")}</p>
        <h1>{title}</h1><p class="lede">{say("同一件事，换个平台会怎样？每篇选一个容易忽略的条件，对照不同企业的写法。样本只覆盖所列协议，不能据此推断整个行业都存在同一问题。", "What changes when you switch services? Each story compares one recurring question across selected agreements. These examples do not establish an industry-wide practice.")}</p></header>"""
        for i, report in enumerate(REPORTS, 1):
            d = report[self.locale]
            brands = dict.fromkeys(brand for qid in report["questions"]
                                   for brand in self.company_names(qid).split(" · "))
            body += f"""<a class="feature-row" href="{self.href('reports/' + report['slug'])}">
              <span class="folio">{i:02d}</span><div><div class="kicker">{h(d["tag"])} · {" / ".join(brands)}</div>
              <h2>{h(d["title"])}</h2><p>{h(d["lead"])}</p></div><b>→</b></a>"""
        return page(title, body, self.locale, self.path, "reports")

    def companies(self):
        self.path = route(self.locale, "companies.html")
        title = self.say("企业深读", "Company studies")
        body = f"""<header class="page-intro"><p class="eyebrow">{self.say("按企业读", "By company")}</p>
        <h1>{title}</h1><p class="lede">{self.say("选一家你常用的服务。顺着一次换机、一笔购买或一个账号的去留，把散落在协议各处的条件串起来。", "Pick a service you use. Follow a phone change, a purchase or an account decision across clauses that rarely appear together.")}</p></header>"""
        for c in COMPANIES:
            d = c[self.locale]
            body += f"""<a class="feature-row firm" href="{self.company_link(c)}">
            <strong>{h(d["name"])}</strong><div><h2>{h(d["title"])}</h2>
            <p>{h(d["lead"])}</p></div><b>→</b></a>"""
        return page(title, body, self.locale, self.path, "companies")

    def short_links(self, ids):
        return "".join(f'<a href="{self.question_link(qid)}">{h(self.copy[qid]["question"])} →</a>'
                       for qid in ids)

    def case_links(self, ids):
        return "".join(f'<a href="{link(self.path, self.originals[k][1])}">{h(self.originals[k][0])} →</a>'
                       for k in ids)

    def contrast(self, company):
        data = company["contrast"]
        links = []
        for row in data["rows"]:
            rid = row["rid"]
            if rule_source(rid) not in company["keys"]:
                raise ValueError("Comparison refers to another company's agreement")
            item = row[self.locale]
            links.append(f'<div><dt>{h(item["title"])}</dt><dd>{h(item["text"])} '
                         f'<a href="{self.href("rules", rid)}">{self.article(rid)} ↗</a></dd></div>')
        return (f'<section class="close-read"><h2>{h(data[self.locale])}</h2>'
                f'<dl>{"".join(links)}</dl></section>')

    def company(self, company):
        self.path = route(self.locale, "companies/" + company["slug"] + ".html")
        d = company[self.locale]
        say = self.say
        keys = company["keys"]
        versions = [self.versions[k] for k in keys]
        covered = {step["qid"] for step in company["steps"]}
        remaining = [qid for qid, q in QUESTIONS.items()
                     if qid not in covered and any(rule_source(r) in keys for r in q["rules"])]
        cases = [k for k, (_, _, vid) in self.originals.items()
                 if any(v["id"] == vid for v in versions)]
        documents = "".join(
            f'<a href="{self.href("sources", site.source_anchor(v["id"]))}">'
            f'{h(source_name(self.locale, v))} ↗</a>' for v in versions)
        dates = " · ".join(sorted({v["observed_at"][:10] for v in versions}))
        if company["slug"] == "microsoft":
            documents += f'<a href="{self.href("versions")}">{say("新旧协议对照", "Compare editions")} →</a>'
        context = "".join(
            f'<li><a href="#step-{i}">{h(step[self.locale]["stage"])}</a></li>'
            for i, step in enumerate(company["steps"], 1))
        blocks = ""
        for i, step in enumerate(company["steps"], 1):
            detail = step[self.locale]
            qid = step["qid"]
            section = SECTIONS.get(qid)
            destination = (section[self.locale]["tag"] if section else
                           say("问题简答", "Short answer"))
            blocks += f"""<section class="company-step" id="step-{i}">
            <p class="kicker">{i:02d} / {h(detail["stage"])}</p>
            <h2>{h(detail["title"])}</h2><p>{h(detail["text"])}</p>
            <a href="{self.question_link(qid)}"><small>{h(destination)}</small>
            {h(self.copy[qid]["question"])} →</a></section>"""
        body = f"""<header class="article-header">
          <a href="{self.href("companies")}">← {say("企业深读", "Companies")}</a>
          <p class="company-name">{h(d["name"])}</p><h1>{h(d["title"])}</h1>
          <p class="lede">{h(d["lead"])}</p><ol class="waypoints">{context}</ol></header>
          <div class="reader-layout"><aside class="reader-toc"><strong>{say("本篇依据", "Agreements")}</strong>
          <nav>{documents}</nav><p class="small-note">{say("研究草稿 · 留存日期", "Research draft · Captured")} {h(dates)}</p></aside>
          <article class="article-body longform">{blocks}
          <p class="takeaway">{h(d["end"])}</p>{self.contrast(company)}
          <h2>{say("继续查阅", "Further reading")}</h2>
          <div class="more-links">{self.short_links(remaining)}{self.case_links(cases)}</div>
          </article></div>"""
        return page(d["name"] + " · " + d["title"], body, self.locale, self.path,
                    "companies", d["lead"])

    def filters(self, items, questions):
        say = self.say
        opts = {h(c[self.locale]["name"]): h(c[self.locale]["name"]) for c in COMPANIES} if questions else {
            k: h(source_name(self.locale, v)) for k, v in self.versions.items()}
        options = "".join(f'<option value="{k}">{v}</option>' for k, v in opts.items())
        stage = (f'<label>{say("类型", "Format")}<select data-level>'
                 f'<option value="">{say("全部", "All")}</option>'
                 f'<option value="long">{say("深度分析", "In depth")}</option>'
                 f'<option value="short">{say("简答", "Short answers")}</option>'
                 f'<option value="original">{say("基础案例", "Original cases")}</option></select></label>'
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
        # A passage can contribute several rules. Give each one a target under one heading.
        groups = {}
        for rid in QUESTIONS[qid]["rules"]:
            name = source_name(self.locale, self.versions[rule_source(rid)])
            groups.setdefault((name, self.article(rid)), []).append(rid)
        rows = []
        for (name, article), ids in groups.items():
            label = f"{h(name)} · {article}"
            if len(ids) == 1:
                rows.append(f'<a href="{self.href("rules", ids[0])}">{label} →</a>')
            else:
                links = " ".join(f'<a href="{self.href("rules", rid)}">'
                                 f'{self.say("解读", "Note")} {n}</a>'
                                 for n, rid in enumerate(ids, 1))
                rows.append(f'<span>{label} &nbsp; {links}</span>')
        return "".join(rows)

    def review_link(self, qid):
        from .community import credit_line
        from . import reviews

        status = self.say(*reviews.STATUS[reviews.status(qid)])
        log = (f'<a href="{self.href("changes", qid)}">{self.say("修订记录", "Decision history")} →</a> · '
               if reviews.history(qid) else "")
        if qid in reviews.PAIR["replay"]:
            log += f'<a href="{self.href("versions")}">{self.say("按两版试算", "Compare both limits")} →</a> · '
        return (f'<p class="review-state">{status} · {log}<a class="review-link" href="{self.href("review", qid)}">'
                f'{self.say("补充依据或指出遗漏", "Add evidence or flag an omission")} →</a></p>'
                + credit_line(self.locale, qid))

    def questions(self, path):
        self.path = path
        say = self.say
        items = []
        for qid, q in self.copy.items():
            owners = self.company_names(qid)
            title = h(q["question"])
            if qid in SECTIONS:
                kind = "long"
                label = h(SECTIONS[qid][self.locale]["tag"])
                content = f'<h2><a href="{self.question_link(qid)}">{title} →</a></h2>'
            else:
                kind = "short"
                label = say("简答", "Short answer")
                content = f"""<details data-answer="{qid}"><summary>{title}</summary>
                  <p>{h(q["analysis"])}</p><p>{say("还需核实", "Check next")} · {h(q["follow_up"])}</p>
                  <div class="references">{self.rule_links(qid)}</div>{self.review_link(qid)}</details>"""
            aliases = FEATURES["keywords"].get(qid, "")
            items.append(f"""<article class="entry question" id="{qid}" data-entry data-keywords="{h(aliases)}"
                data-owner="{owners}" data-level="{kind}">
                <div class="kicker">{owners} &nbsp; / &nbsp; {label}</div>{content}</article>""")
        for key, (title, target, version) in self.originals.items():
            service = next(k for k, v in self.versions.items() if v["id"] == version)
            owner = h(self.company_for(service)[self.locale]["name"])
            anchor = 'id="originals"' if key == next(iter(self.originals)) else ''
            items.append(f"""<article class="entry question" {anchor} data-entry
                data-owner="{owner}" data-level="original">
                <div class="kicker">{owner} / {say("基础案例", "Original case")}</div>
                <h2><a href="{link(self.path, target)}">{h(title)} →</a></h2></article>""")
        body = (site.intro(self.locale, "cases_eyebrow", "cases_title", "cases_lede")
                + self.filters(items, True))
        return page(t(self.locale, "cases_title"), body, self.locale, path, "cases")

    def rules(self):
        self.path = route(self.locale, "rules.html")
        say = self.say
        title = say("条款索引", "Rule index")
        items = []
        for rid, r in RULES.items():
            key = rule_source(rid)
            v = self.versions[key]
            related = [qid for qid, q in QUESTIONS.items() if rid in q["rules"]]
            links = "".join(f'<a href="{self.question_link(q)}">{h(self.copy[q]["question"])} →</a>'
                            for q in related)
            items.append(f"""<article id="{rid}" data-entry data-owner="{key}" class="entry rule">
            <div class="kicker">{h(source_name(self.locale, v))} · {self.article(rid)}</div>
            <p>{h(self.rule_text(rid))}</p><div class="references">{links}</div>
            <details><summary>{say("核对出处", "Check source")}</summary>
            <a href="{safe_url(v["official_url"])}">{say("官方协议", "Official terms")} ↗</a> ·
            <a href="{self.href("sources", site.source_anchor(v["id"]))}">{say("版本与出处", "Version and source")}</a>
            <p>{say("留存日期", "Captured")} {h(v["observed_at"][:10])} ·
            {say("规范化原文字位", "Normalized character range")} [{r["start"]}, {r["end"]})</p>
            <code>{h(r["span_sha256"])}</code></details></article>""")
        body = f"""<header class="page-intro"><p class="eyebrow">{say("研究资料", "Research notes")}</p>
        <h1>{title}</h1><p class="lede">{say("按协议查找我们对条款的解读。同一段原文可以包含多条规则。以下是项目释义，查阅原文请使用每条下方的出处链接。", "Find our reading of each rule. One passage can contain several rules. These notes are paraphrases. Use each source link for the original terms.")}</p>
        <a href="{self.href("sources")}">{say("查阅原文短引", "Read selected excerpts")} →</a></header>"""
        return page(title, body + self.filters(items, False), self.locale, self.path, "rules")

    def exercise(self, slug):
        say = self.say
        if slug == "accounts":
            return f"""<aside class="experiment" hidden data-demo="accounts">
            <h2>{say("旧账单让注销失败，还能重新申请吗？", "Can you reapply after a late bill?")}</h2>
            <p>{say("假设是豆包关联主账号，欠费是唯一障碍。切换失败后的条件，看看能否缴费后重提。替代途径仅为改写建议。", "Assume a linked main account with debt as the sole obstacle. Change the conditions after failure. Alternative payment is a proposal.")}</p>
            <label><input type="checkbox" data-cloud checked> {say("云端已解除登录限制", "Cloud login is restored")}</label>
            <label><input type="checkbox" data-id-live> {say("豆包身份可用", "Doubao identity works")}</label>
            <label><input type="checkbox" data-alt> {say("另有独立缴费途径", "Independent payment is available")}</label>
            <output aria-live="polite"></output><a href="#Q50">{say("查看静默期分析", "Read about the quiet period")} →</a></aside>"""
        if slug == "syndication":
            return f"""<aside class="experiment" hidden data-demo="syndication">
            <h2>{say("哪些去向还缺许可？", "Which destinations lack coverage?")}</h2>
            <p>{say("假设唯一一件受限素材已获准在抖音发布。勾选准备分发的其他站点，看看需要补查哪里。只演示许可范围。", "One asset is cleared for Douyin alone. Select other candidate sites to test coverage. This is a license example only.")}</p>
            <label><input type="checkbox" data-site checked> {say("西瓜视频", "Xigua")}</label>
            <label><input type="checkbox" data-site checked> {say("今日头条", "Toutiao")}</label>
            <label><input type="checkbox" data-site> {say("悟空浏览器", "Wukong Browser")}</label>
            <output aria-live="polite"></output><a href="#Q58">{say("查看分发分析", "Inspect distribution")} →</a></aside>"""
        if slug == "bytedance":
            return f"""<aside class="experiment" hidden data-demo="bytedance">
            <h2>{say("关掉下载，配乐还能被拿走吗？", "Downloads off. Can someone still reuse the music?")}</h2>
            <p>{say("假设下载能取出音乐，合拍能复用原声，其他途径都已关闭。试着改变两项设置。", "Suppose a download exposes the track and a duet reuses the audio. Assume no other routes. Change the two settings.")}</p>
            <label><input type="checkbox" data-download> {say("允许下载", "Allow downloads")}</label>
            <label><input type="checkbox" data-remix checked> {say("允许合拍", "Allow duets")}</label>
            <output aria-live="polite"></output>
            <a href="#Q43">{say("如果合拍只保留画面呢？", "What if duets omit the audio?")} →</a></aside>"""
        if slug == "refunds":
            return f"""<aside class="experiment" hidden data-demo="refunds">
            <h2>{say("同样玩了两小时，有多少算测试？", "Two hours played. How much was beta testing?")}</h2>
            <p>{say("假设直接预购的电脑游戏还未发售，Epic 标为自助可退，按测试版也受时长限制的读法比较。只看时长。", "Direct PC pre-orders before release. Assume Epic self-service and apply the beta restriction. Compare time only.")}</p>
            <label>{say("Beta 测试分钟数", "Beta minutes")} <strong data-value>120</strong>
            <input type="range" min="0" max="120" value="120"></label>
            <p>{say("其余提前游玩分钟数", "Other early minutes")} <b data-early>0</b></p>
            <output aria-live="polite"></output></aside>"""
        if slug == "notices":
            return f"""<aside class="experiment" hidden data-demo="notices">
            <h2>{say("你会把这封信算作已收到吗？", "Would you count this as received?")}</h2>
            <p>{say("假设网盘和总存储都已超额，通知邮件被挡住了。用户还没有回复，也没有清理。试着换一个条件。", "Both quotas are exceeded. The email was blocked. The user has neither replied nor freed space. Change one fact.")}</p>
            <fieldset><legend>{say("用户还收到过什么？", "What else reached the user?")}</legend>
            <label><input type="radio" name="receipt" value="no" checked> {say("没有其他通知", "Nothing else")}</label>
            <label><input type="radio" name="receipt" value="yes"> {say("另有短信送达", "A text arrived")}</label>
            <label><input type="radio" name="receipt" value="early"> {say("停收前已收到本次通知", "This notice arrived earlier")}</label></fieldset>
            <div class="route-map"><span>{say("已发出", "Sent")}</span><b>→</b>
            <span data-receipt>{say("未收到", "Not received")}</span><b>→</b>
            <span>{say("未回复", "No reply")}</span></div>
            <output aria-live="polite"></output></aside>"""
        if slug == "deadlines":
            return f"""<aside class="experiment" hidden data-demo="deadlines">
            <h2>{say("把订阅结束的日子往后挪", "Move the expiry date")}</h2>
            <p>{say("假设订阅期间没再登录，也没有别的保护。下图比较两种算法的截止点。有效订阅期间仍有保护，越过第一条线不会自动关闭账号。", "Assume no later login or other exceptions. The bars show two deadlines. Passing the first while the subscription is active does not automatically close the account.")}</p>
            <label>{say("订阅到期时，距上次登录已有", "Time from last login to expiry")}
            <strong data-value>36</strong> {say("个月", "months")}
            <input type="range" min="0" max="48" step="1" value="36"></label>
            <div class="bar-label">{say("按上次登录算", "From login")}<b>{say("第 24 月", "Month 24")}</b></div>
            <div class="bar"><i style="width:33.333%"></i></div>
            <div class="bar-label">{say("按订阅结束算", "From expiry")}<b data-end></b></div>
            <div class="bar shifted"><i data-fill></i></div>
            <output aria-live="polite"></output></aside>"""
        return f"""<aside class="experiment" hidden data-demo="licenses">
        <h2>{say("谁付了这 100 元？", "Who paid the 100?")}</h2>
        <p>{say("假设只有成员余额和组织者付款两种来源，交易成功。拖动余额，看付款和访问资格如何变化。", "Assume a successful purchase funded only by credit and the organizer. Move the slider to see who pays and who can watch.")}</p>
        <label>{say("成员可用余额", "Member credit")} <strong data-value>30</strong>
        <input type="range" min="0" max="100" step="1" value="30"></label>
        <div class="bar-label"><b data-member></b><b data-payer></b></div>
        <div class="bar split"><i data-fill></i></div>
        <label><input type="checkbox" data-own> {say("组织者另有当前可用的独立观看资格", "The organizer has a separate, usable viewing entitlement")}</label>
        <output aria-live="polite"></output></aside>"""

    def chapter(self, qid):
        q = self.copy[qid]
        say = self.say
        model = QUESTIONS[qid]["model"]
        feature = FEATURES["stories"][qid][self.locale]
        if self.locale == "zh-CN":
            story = feature["story"]
            more = chinese_story(qid)
        else:
            story = q["story"][:2]
            more = "".join(f"<p>{h(p)}</p>" for p in q["story"][2:])
            if qid in SUPPORT:
                more += f'<p><a href="{safe_url(SUPPORT[qid])}">Apple’s additional guidance ↗</a></p>'
            for ref in QUESTIONS[qid].get("supplements", []):
                more += f'<p><a href="{safe_url(ref["url"])}">Epic · {h(ref["section"])} ↗</a></p>'
        sources = dict.fromkeys(rule_source(r) for r in QUESTIONS[qid]["rules"])
        originals = " ".join(f'<a href="{safe_url(self.versions[k]["official_url"])}">'
                             f'{h(source_name(self.locale, self.versions[k]))} ↗</a>' for k in sources)
        if QUESTIONS[qid].get("supplements"):
            originals += f'<p>{say("另有在线补充说明，未留存完整快照，详见研究原稿。", "The linked store and help articles were read online only. No complete captures.")}</p>'
        return f"""<section class="chapter" id="{qid}" data-answer="{qid}">
          <div class="kicker">{self.company_names(qid, links=True)}</div>
          <h2>{h(feature["title"])}</h2>
          {"".join(f"<p>{h(p)}</p>" for p in story)}
          <p class="open-check"><strong>{say("还需核实", "What to check")}</strong> {h(q["follow_up"])}</p>
          {self.review_link(qid)}
          <details><summary>{say("展开研究原稿与依据", "Further analysis and sources")}</summary>
          {more}<p>{say("条款解读", "Rule notes")}</p>
          <div class="references">{self.rule_links(qid)}</div>
          <p>{say("官方原文", "Official terms")}</p><div class="references">{originals}</div></details>
          <details><summary>{say("查看推理与证明", "Inspect reasoning and proof")}</summary>
          <p>{h(q["analysis"])}</p><p>{say("证明只检验列明假设下的推论。", "The proof tests the stated assumptions only.")}</p>
          <pre tabindex="0"><code>{h(LEAN[model].strip())}</code></pre>
          <a href="{self.href("reproduce")}">{say("如何复核", "How to reproduce")} →</a></details>
        </section>"""

    def report(self, report):
        slug = report["slug"]
        self.path = route(self.locale, "reports/" + slug + ".html")
        say = self.say
        data = report[self.locale]
        contents = ""
        for qid in report["questions"]:
            brands = self.company_names(qid)
            label = "" if " · " in brands else brands + " · "
            contents += (f'<a data-toc-link href="#{qid}">{label}'
                         f'{h(FEATURES["stories"][qid][self.locale]["title"])}</a>')
        compare = "".join(f'<li><strong>{h(label)}</strong><span>{h(body)}</span></li>'
                          for label, body in data["compare"])
        series = next((group for group in FEATURES["series"] if slug in group), [])
        related = "".join(
            f'<a href="{self.href("reports/" + r["slug"])}">{h(r[self.locale]["tag"])} →</a>'
            for r in REPORTS if r["slug"] in series and r != report)
        if related:
            contents += f'<strong>{say("同系列", "In this series")}</strong>{related}'
        body = f"""<header class="article-header">
        <a href="{self.href("reports")}">← {say("行业专题", "All topics")}</a> &nbsp; / &nbsp; {h(data["tag"])}
        <h1>{h(data["title"])}</h1><p class="lede">{h(data["lead"])}</p>
        <p class="small-note">{say("研究草稿 · 假设场景。各题列出复核状态，留存日期见条款出处。", "Research draft · Hypothetical cases. Each question shows review status. See source records for capture dates.")}</p></header>
        <div class="reader-layout"><aside class="reader-toc"><strong>{say("本篇目录", "In this report")}</strong>
        <nav>{contents}</nav></aside><article class="article-body longform">
        <p class="opening">{h(data["opening"])}</p>
        <ol class="compare-scenes">{compare}</ol>
        {self.exercise(slug)}
        {"".join(self.chapter(qid) for qid in report["questions"])}
        <h2>{say("下次读到这样的条款", "Next time you see a clause like this")}</h2>
        <p class="takeaway">{h(data["closing"])}</p>
        {self.related(report)}
        </article></div>"""
        return page(data["title"], body, self.locale, self.path, "reports", data["lead"])

    def related(self, report):
        links = self.short_links(report["notes"]) + self.case_links(report["cases"])
        if not links:
            return ""
        return f"""<details><summary>{self.say("本专题的其他问题", "Related questions")}</summary>
        <div class="more-links">{links}</div></details>"""


def pages(locale, findings):
    reader = Reader(locale, findings)
    ids = [qid for report in REPORTS for qid in report["questions"] + report["notes"]]
    if len(ids) != len(set(ids)) or set(ids) != QUESTIONS.keys():
        raise ValueError("Each study question needs one topic")
    for c in COMPANIES:
        for step in c["steps"]:
            if not any(rule_source(r) in c["keys"] for r in QUESTIONS[step["qid"]]["rules"]):
                raise ValueError("Company and question sources differ")
    if set(BOOK[locale]["rules"]) != RULES.keys() or BOOK["en"]["questions"].keys() != QUESTIONS.keys():
        raise ValueError("Study translations do not match the research records")
    modeled = {qid for qid, q in QUESTIONS.items() if "model" in q}
    if modeled != SECTIONS.keys() or CHAPTERS.keys() != modeled:
        raise ValueError("Report chapters differ from modeled questions")
    result = {}
    for name, html in [
        ("index", reader.home(route(locale, "index.html"))),
        ("cases", reader.questions(route(locale, "cases.html"))),
        ("companies", reader.companies()), ("reports", reader.reports()), ("rules", reader.rules()),
    ]:
        result[route(locale, name + ".html")] = html
    for company in COMPANIES:
        result[route(locale, "companies/" + company["slug"] + ".html")] = reader.company(company)
    for report in REPORTS:
        result[route(locale, "reports/" + report["slug"] + ".html")] = reader.report(report)
    return result
