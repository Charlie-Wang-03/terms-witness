"""Bilingual progress, decisions and guidance for readers and maintainers."""
from . import reviews
from .community import TASKS
from .reading import DATA, QUESTIONS, REPORTS, RULES, Reader
from .site import REPO_URL, h, page, route, safe_url, t


class Progress(Reader):
    def start(self, name, title, lead):
        self.path = route(self.locale, name + ".html")
        s = self.say
        links = "".join(f'<a href="{self.href(key)}">{label} →</a>' for key, label in [
            ("progress", s("研究进展", "Progress")), ("changes", s("修订记录", "Decision log")),
            ("versions", s("协议变更", "Agreement history")),
            ("review-guide", s("复核指南", "Review guide")), ("review", s("参与复核", "Review a question"))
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
        extra = (f'<details><summary>{s("查看问题", "View questions")}</summary><ul>{rows}</ul></details>'
                 if rows else "")
        return f"""<section class="measure"><h3>{name}</h3>
          <p class="fraction">{len(members)} <span>/ {total}</span></p>
          <p>{note}</p>{extra}</section>"""

    def dashboard(self, counts):
        s = self.say
        title = s("研究进展", "Research progress")
        body = self.start("progress", title, s(
            "我们读了哪些条款？有哪些猜想已经排除？点开数字下的问题，就能回到那段分析和依据。",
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
          <p>{s(f"从 {documents} 份文件整理出 {len(RULES)} 条规则解读，沿着 {len(QUESTIONS)} 个问题做研究。各项可能重叠，不能相加，也不能推算整份协议的覆盖率。", f"{len(RULES)} rule notes from {documents} documents inform {len(QUESTIONS)} questions. Counts can overlap and do not measure coverage of entire agreements.")}</p>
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
        work = [
            ("Q13", s("订阅到期后，时钟从哪天开始？", "Which clock starts at expiry?"),
             s("寻找写明具体期限的官方例子。分开记录最后登录、到期和再次登录。", "Find a worked example with dates for last sign-in, expiry and a later sign-in.")),
            ("Q09", s("替家人付款，能保留观看权吗？", "Does paying preserve access?"),
             s("核对内容资格和成员离开条件。找一个有独立许可的对照场景。", "Check eligibility and departure conditions against a case with independent access.")),
            ("Q31", s("停收的邮箱能否接到整改通知？", "Can a blocked inbox receive a warning?"),
             s("寻找服务邮件豁免或备用渠道的公开依据，区分发出与收到。", "Look for an exemption or alternative channel and distinguish dispatch from receipt."))]
        cards = "".join(f"""<div><p class="kicker">{self.company_names(qid)}</p><h3>{title}</h3><p>{note}</p>
                   <a href="{self.href("review", qid)}">{s("核对这一题", "Check this question")} →</a></div>"""
                        for qid, title, note in work)
        return f"""<section class="track" id="directions"><h2>{s("接下来查什么", "Research priorities")}</h2>
          <p>{s("先看影响付款与账号访问的问题。有新反证时，优先重看受影响的判断。", "We prioritize payment and account access, and reopen readings challenged by new evidence.")}</p>
          <div class="research-priorities">{cards}</div>
          <p><a href="{self.href("versions")}">{s("微软积分规则改了，旧判断还成立吗？", "Do the old Microsoft Rewards examples still hold?")} →</a> ·
          <a href="{REPO_URL}/discussions/categories/ideas">{s("提议研究方向", "Suggest a topic")} ↗</a></p></section>"""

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
                  <dl>{terms}</dl><div class="review-actions">{refs}
                  <a href="{safe_url(old)}">{s("查看旧稿", "Earlier wording")} ↗</a></div>"""
                if independent:
                    body += f'<a href="{safe_url(event["review"]["permalink"])}">{s("原始意见", "Source opinion")} ↗</a>'
                body += f"""<details><summary>{s("核对版本和命题", "Version and claims")}</summary>
                  <p>{h(" · ".join(event["versions"]))}</p><p>{h(", ".join(event["checks"])) or s("文本核对，未作形式化证明。", "Text only, no proof.")}</p></details></section>"""
            thread = TASKS[qid].get("issue")
            discussion = (f'<a href="{REPO_URL}/issues/{int(thread)}">{s("讨论原帖", "Discussion")} ↗</a>'
                          if thread else "")
            body += f"""<div class="review-actions"><a href="{self.question_link(qid)}">{s("查看当前正文", "Current reading")} →</a>
               <a href="{self.href("review", qid)}">{s("提出不同意见", "Challenge this")} →</a>{discussion}</div></article>"""
        return page(title, body, self.locale, self.path, "progress")

    def guidance(self):
        s = self.say
        title = s("独立复核指南", "Independent review guide")
        body = self.start("review-guide", title, s(
            "复核时先独立读原文，写下会改变判断的条件，再看模型。只想补一句依据，也可以直接留言。",
            "Read the terms on your own first. Write down what could change the result before checking the model. Short comments are also welcome."))
        steps = [
            (s("先界定范围", "Set the scope"),
             s("记录问题、官方网址、条号、版本、产品、地区和用户。对照定义与关联政策，区分发布日期和生效日。只引用必要的短句。", "Identify the question, official URL, section, version, product, region and user. Check definitions and related policies. Distinguish publication and effective dates. Quote sparingly.")),
            (s("尝试推翻一种解释", "Challenge a reading"),
             s("列出谁可以做什么、谁有义务，以及适用例外、起算点和期限。只改变一个条件，看看结论是否变化。找不到依据就保留未知。", "List permissions, duties, exceptions, starting events and deadlines. Change one condition at a time. Leave unsupported facts open.")),
            (s("把原文对回模型", "Compare text with assumptions"),
             s("例如，家庭共享模型需要当前独立观看资格。请检查把它换成过去付过款会误判哪些人。指出缺少的前提或反例，不要求写 Lean。未建模的问题可以只核对文字。", "For example, who would be misclassified if a model replaced current independent access with past payment? Explain a missing premise or counterexample. No Lean required. A text-only question needs a textual check.")),
            (s("说明独立性和利益关系", "Explain independence and interests"),
             s("在题目下填写可选复核说明，注明是否参与过原分析、与相关企业或服务的关系、用过哪些辅助工具。原作者自查、自动生成内容及投票不计为独立人审。不要公开个人或内部资料。", "Use the optional review fields. Disclose prior authorship, relevant interests and tool assistance without private details. Author checks, generated responses and votes do not count as independent human review."))]
        items = "".join(f"<li><h3>{heading}</h3><p>{text}</p></li>" for heading, text in steps)
        body += f"""<div class="narrow-body"><ol class="review-steps">{items}</ol>
          <a class="read-on" href="{self.href("review")}">{s("选择复核问题", "Choose a question")} →</a>
          <section class="join-note"><h2>{s("维护者如何处理", "How maintainers respond")}</h2>
          <p>{s("先查重，保留来信出处和相反解释。核实复核人与原作者的关系、利益声明、版本和证据。优先处理具体反证、扣款和访问权。", "Link duplicate threads and preserve dissent. Verify independence, disclosures, version and evidence. Prioritize specific counterexamples, charges and access.")}</p>
          <p>{s("说明维持或修订的理由，记录影响与复验结果。分歧未解时并列展示。把决定和正文链接回告原帖，署名单独征求同意。版本或前提改变后重新核对。", "Document the decision, impact and recheck. Keep unresolved readings visible. Reply on the original thread with links. Obtain separate consent for credit and reopen changed inputs.")}</p>
          <a href="{REPO_URL}/blob/main/CONTRIBUTING.md">{s("维护者操作说明", "Maintainer instructions")} ↗</a></section></div>"""
        return page(title, body, self.locale, self.path, "progress")
