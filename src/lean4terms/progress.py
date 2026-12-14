"""Bilingual progress, decisions and guidance for readers and maintainers."""
from . import reviews
from .community import THREADS
from .reading import DATA, QUESTIONS, REPORTS, RULES, Reader
from .site import REPO_URL, h, page, route, safe_url, t


class Progress(Reader):
    def start(self, name, title, lead):
        self.path = route(self.locale, name + ".html")
        s = self.say
        links = "".join(f'<a href="{self.href(key)}">{label} →</a>' for key, label in [
            ("progress", s("研究进展", "Progress")), ("changes", s("修订记录", "Decision log")),
            ("versions", s("早期版本研究", "Edition study")),
            ("review-guide", s("复核指南", "Review guide")), ("contribute", s("参与贡献", "Contribute"))
        ] if key != name)
        return f"""<header class="page-intro progress-head">
          <p class="overline">{s("公开研究", "Open research")}</p>
          <h1>{title}</h1><p class="lede">{lead}</p>
          <nav class="review-actions">{links}</nav></header>"""

    def measure(self, name, members, denominator, note):
        s = self.say
        rows = ""
        for qid in members:
            q = QUESTIONS[qid]
            proof = ""
            if denominator == "models":
                proof = f'<small>{h(q["model"])} · {h(", ".join(q["rewrite_checks"]))}</small>'
            rows += f'<li><a href="{self.question_link(qid)}">{h(self.copy[qid]["question"])} →</a>{proof}</li>'
        total = sum("model" in q for q in QUESTIONS.values()) if denominator == "models" else len(QUESTIONS)
        extra = (f'<details><summary>{s("查看相关分析", "Related analyses")}</summary><ul>{rows}</ul></details>'
                 if rows else "")
        return f"""<section class="measure"><h3>{name}</h3>
          <p class="fraction">{len(members)} <span>/ {total}</span></p>
          <p>{note}</p>{extra}</section>"""

    def dashboard(self, counts):
        s = self.say
        title = s("研究进展", "Research progress")
        body = self.start("progress", title, s(
            "按建模、验证与独立审查状态汇总早期研究。展开各项可查阅对应的分析和依据。",
            "Which readings have we tested or ruled out? Expand a list to return to the evidence behind each count."))
        statuses = {q: reviews.status(q) for q in QUESTIONS}
        modeled = [k for k, q in QUESTIONS.items() if q.get("model")]
        rewritten = [k for k in modeled if QUESTIONS[k].get("rewrite_checks")]
        excluded = [k for k, q in QUESTIONS.items() if q["assessment"] == "排除误报"]
        disputed = [k for k in QUESTIONS if statuses[k] == "disputed"]
        done = [k for k in QUESTIONS if statuses[k] == "done"]
        stale = [k for k in QUESTIONS if statuses[k] == "stale"]
        sections = [
            (s("已有模型", "Modeled"), modeled, "study",
             s("能在所列假设下检查推论，无法据此判断平台实际行为。", "Tests consequences under stated assumptions. It cannot establish actual platform behavior.")),
            (s("改写经过检验", "Proposed changes tested"), rewritten, "models",
             s("分母仅含已建模问题。每项都列出检验改写的命题，未表示企业采纳。", "Among modeled questions only. Linked claims test proposed changes. Adoption is unknown.")),
            (s("初筛排除的误报", "Ruled out in screening"), excluded, "study",
             s("原文或反例排除了一种推断，仍欢迎质疑。", "A reading was ruled out by a passage or counterexample. Challenges are welcome.")),
            (s("完成独立复核", "Independently reviewed"), done, "study",
             s("仅计当前材料有独立人审意见且已作决定的问题。项目自查另记。", "Current inputs with a documented human review and decision. Editorial checks are separate.")),
            (s("复核仍有争议", "Open disputes"), disputed, "study",
             s("只计已记录且未解决的复核分歧。研究中比较多种读法另算。", "Unresolved review disagreements only. Comparing readings in a model does not count.")),
            (s("需重新复核", "Recheck needed"), stale, "study",
             s("旧版判断依赖的规则有变，或既有决定的依据已变化。版本对照限已留存材料。", "A rule behind an earlier reading or evidence behind a decision changed. Comparisons use saved editions only."))]
        documents = len(set(DATA["version_ids"].values()))
        body += f"""<section class="study-scope"><h2>{s("跨协议研究", "Cross-agreement study")}</h2>
          <p>{s(f"从 {documents} 份文件整理出 {len(RULES)} 条规则解读，读本选录 {len(QUESTIONS)} 项分析。各项可能重叠，不能相加，也不能推算整份协议的覆盖率。", f"{len(RULES)} rule notes from {documents} documents inform {len(QUESTIONS)} questions. Counts can overlap and do not measure coverage of entire agreements.")}</p>
          <div class="measures">{"".join(self.measure(*item) for item in sections)}</div></section>"""
        body += f'<section class="track"><h2>{s("按专题看", "By topic")}</h2>'
        for report in REPORTS:
            ids = report["questions"] + report["notes"]
            n = len(ids)
            modeled_n = sum(q in modeled for q in ids)
            reviewed_n = sum(q in done for q in ids)
            body += f"""<div class="track-line"><a href="{self.href("reports/" + report["slug"])}">{h(report[self.locale]["tag"])} →</a>
              <meter min="0" max="{n}" value="{modeled_n}" aria-label="{s("建模问题", "Modeled questions")}"></meter>
              <span>{s("建模", "Modeled")} {modeled_n}/{n} · {s("独立复核", "Reviewed")} {reviewed_n}/{n}</span></div>"""
        registry = counts["by_collection"]["registry"]["cases"]
        china = counts["by_collection"]["china_research"]["cases"]
        body += f"""<p class="small-note">{s(f"基础案例另计。美国登记案例 {registry} 个，中国平台研究案例 {china} 个。与专题共用部分材料。", f"Separate collections include {registry} US registry cases and {china} China research cases. Some sources overlap with this study.")}
          <a href="{self.href("cases", "originals")}">{s("查看基础案例", "Original cases")} →</a></p></section>"""
        body += self.directions()
        resources = "".join(f'<a href="{self.href(k)}">{h(t(self.locale, "nav_" + k))} →</a>'
                            for k in ("method", "reproduce", "rules", "sources", "findings"))
        body += f'<nav class="review-actions research-links">{resources}</nav>'
        return page(title, body, self.locale, self.path, "progress")

    def directions(self):
        s = self.say
        return f"""<section id="directions"><h2>{s("研究方向", "Research directions")}</h2>
        <p>{s("后续工作关注跨条款推导、竞争性解释、反例边界与修订影响。条款定位、模型构建和已验证性质的覆盖范围分别核算。","Research priorities include composition, alternative interpretations, counterexamples and revision impact. Passage indexing, formal modeling and property proofs have different scopes.")}</p></section>"""

    def changes(self):
        s = self.say
        title = s("修订与复核记录", "Decisions and revisions")
        body = self.start("changes", title, s(
            "修订、维持原判断和保留分歧都在这里记录。点击条号查看依据，点开旧稿比较变化。",
            "Find revisions, retained readings and disagreements. Follow the section links or compare the previous text."))
        independent = sum(e["origin"] == "independent" for e in reviews.EVENTS)
        editorial = len(reviews.EVENTS) - independent
        body += f"""<aside class="join-note">{s(f"按记录计，项目自查 {editorial} 条，独立人审意见 {independent} 条。同一问题可以有多条记录。", f"{editorial} project checks and {independent} independent human reviews. A question can have multiple entries.")}
          {s("技术复验和编辑决定都不能代替独立意见或发布批准。", "Technical checks and editorial decisions cannot replace independent assessment or approval.")}</aside>"""
        by_date = sorted(reviews.EVENTS, key=lambda e: e["date"], reverse=True)
        for qid in dict.fromkeys(e["question"] for e in by_date):
            state = s(*reviews.STATUS[reviews.status(qid)])
            body += f"""<article class="log-entry" id="{qid}">
            <p class="kicker">{self.company_names(qid)} · {state}</p><h2>{h(self.copy[qid]["question"])}</h2>"""
            for event in reversed(reviews.history(qid)):
                independent = event["origin"] == "independent"
                origin = s("独立人审", "Independent review") if independent else s("项目自查", "Project check")
                fields = dict(reviews.FIELDS)
                if independent:
                    fields = {"opinion": ("复核意见", "Opinion"), "interests": ("利益声明", "Disclosure"), **fields}
                terms = "".join(f'<dt>{s(*label)}</dt><dd>{h(event[self.locale][key])}</dd>'
                                for key, label in fields.items())
                refs = "".join(f'<a href="{self.href("rules", rid)}">{h(rid)} · {self.article(rid)} →</a>'
                               for rid in event["rules"])
                old = f'{REPO_URL}/blob/{event["base"]}/{event["previous"]}'
                body += f"""<section><h3><time>{h(event["date"])}</time> · {origin} · {s(*reviews.DECISIONS[event['decision']])}</h3>
                  <details><summary>{s("修订依据与原始记录", "Rationale and sources")}</summary><dl>{terms}</dl><div class="review-actions">{refs}
                  <a href="{safe_url(old)}">{s("查看旧稿", "Earlier wording")} ↗</a></div>"""
                if independent:
                    body += f'<a href="{safe_url(event["review"]["permalink"])}">{s("原始意见", "Source opinion")} ↗</a>'
                body += f"""
                  <p>{h(" · ".join(event["versions"]))}</p><p>{h(", ".join(event["checks"])) or s("文本核对，未作形式化证明。", "Text only, no proof.")}</p></details></section>"""
            thread = THREADS.get(qid)
            discussion = (f'<a href="{REPO_URL}/issues/{int(thread)}">{s("讨论原帖", "Discussion")} ↗</a>'
                          if thread else "")
            body += f"""<div class="review-actions"><a href="{self.question_link(qid)}">{s("查看当前正文", "Current reading")} →</a>
               <a href="{self.href("contribute", "professionals")}">{s("专业复核", "Professional review")} →</a>{discussion}</div></article>"""
        return page(title, body, self.locale, self.path, "progress")

    def guidance(self):
        s = self.say
        title = s("独立复核指南", "Independent review guide")
        body = self.start("review-guide", title, s(
            "独立复核关注条文与模型之间的对应关系。请先依据原文形成判断，再核对报告采用的假设和证明。",
            "Independent review examines how the model represents the text. Form a reading from the original before checking the assumptions and proofs."))
        sections = [
            ("确认范围", "Scope", "记录协议版本、适用主体、地区与条文位置。核实交叉引用和例外是否适用。", "Identify the edition, parties, jurisdiction and passages. Verify cross-references and exceptions."),
            ("检查形式化翻译", "Translation", "区分规范类型、必要条件与充分条件。提出替代解释，说明它会改变哪项推导，列出尚缺的事实。", "Check normative force, necessity and sufficiency. Identify alternative readings, the inferences affected and missing facts."),
            ("声明独立性", "Independence", "注明复核日期、参与原研究的情况、利益关系、工具协助及可公开范围。原作者自查、企业说明和自动验证分别记录，均不能代替独立人审。", "Disclose date, involvement, interests, tool use and permission to publish. Author checks, company statements and automated verification do not substitute for independent review."),
            ("处理与追溯", "Decision history", "维护者核实证据和独立性，保留不同意见，记录理由及复验结果。版本或关键前提变化后重新评估。网站署名另行征得同意。", "Maintainers check evidence and independence, preserve dissent and document decisions and reruns. Reassess changed premises or editions. Website credit requires consent."),
        ]
        body += '<div class="narrow-body">' + "".join(
            f"<h2>{s(cn,en)}</h2><p>{s(a,b)}</p>" for cn,en,a,b in sections) + "</div>"
        return page(title, body, self.locale, self.path, "contribute")
