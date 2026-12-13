"""Public participation paths. Only curated metadata enters the static site."""
import json
from urllib.parse import urlencode

from . import reviews
from .corpus import rule_source
from .reading import COMPANIES, FEATURES, QUESTIONS, REPORTS, RULES, Reader, read
from .site import REPO_URL, ROOT, SITE_URL, h, page, route, safe_url

DATA = json.loads(read(ROOT / "web/review.json"))
TASKS = DATA["tasks"]
TOPIC = {q: r for r in REPORTS for q in r["questions"] + r["notes"]}
FORMS = {
    "lead": ("提出新疑点", "Flag a new issue"),
    "review": ("纠正已有研究", "Correct a reading"),
    "nominate": ("提名企业或协议", "Suggest an agreement"),
    "update": ("报告协议更新", "Report changed terms"),
    "model": ("改进模型或证明", "Improve a model"),
}


def feedback_url(target, context):
    return safe_url(REPO_URL + "/issues/new?" + urlencode({
        "template": "review.yml", "target": target, "context": context,
    }))


def credit_line(locale, qid):
    names = [h(c["name"]) for c in DATA["credits"] if c.get("question") == qid and c.get("consent") is True]
    if not names:
        return ""
    label = "参与者" if locale == "zh-CN" else "Contributors"
    return f'<p class="small-note">{label} · {" · ".join(names)}</p>'


class Community(Reader):
    def landing(self):
        self.path = route(self.locale, "contribute.html")
        say = self.say
        title = say("参与共建", "Contribute")
        forms = "".join(f'<a href="{REPO_URL}/issues/new?template={k}.yml">{say(*text)} ↗</a>'
                        for k, text in FORMS.items())
        discussions = "".join(
            f'<a href="{REPO_URL}/discussions/categories/{slug}">{say(zh, en)} ↗</a>'
            for slug, zh, en in [
                ("q-a", "条款疑问", "Ask a question"), ("ideas", "研究选题", "Suggest a study"),
                ("general", "讨论条款解释", "Discuss interpretations"),
                ("show-and-tell", "分享模型和工具", "Share a model or tool"),
                ("polls", "社区活动意向调查", "Community preferences"),
            ])
        body = f"""<header class="page-intro join-head">
          <p class="overline">{title}</p><h1>{say("你看到了我们漏掉的条件吗？", "What did we miss?")}</h1>
          <p class="lede">{say("一条官方说明，一个例外，甚至一句“换成这种情况，结果就不同了”，都能帮助我们改正研究。无需写代码。", "A link, a missing exception or a situation that changes the answer can improve a study. No code required.")}</p>
          <div class="review-actions"><a class="read-on" href="{self.href("review")}">{say("选一道题", "Find a question")} →</a>
          <a href="{self.href("review", "round")}">{say("随机试三题", "Try three at random")} →</a></div></header>
          <div class="join-grid">
          <section><h2>{say("有新线索", "Bring evidence")}</h2>
          <p>{say("先查有没有人提出过。已有任务请直接留言，认领时写明想查哪一点。", "Check for an existing thread. Comment there to share evidence or say what you will check.")}</p>
          <div class="join-list"><a href="{REPO_URL}/issues">{say("查找已有任务", "Find a thread")} ↗</a>{forms}</div></section>
          <section><h2>{say("想找人讨论", "Talk it over")}</h2>
          <p>{say("在 GitHub 公开讨论。社区投票只用于了解活动偏好，条款解释要看依据。", "Discussions are public on GitHub. Polls help plan activities. Interpretations require evidence.")}</p>
          <div class="join-list">{discussions}</div>
          <h2>{say("会读原文或写证明", "Check a clause or proof")}</h2>
          <p>{say("核对一句话的适用范围，或用真值表、Lean 检查一个边界条件。", "Check the scope of a sentence or test a boundary with a truth table or Lean.")}</p>
          <a href="{REPO_URL}/blob/main/CONTRIBUTING.md">{say("阅读分步指南", "Contribution guide")} ↗</a></section></div>
          <section class="join-note"><h2>{say("提交后会怎样？", "What happens next?")}</h2>
          <p>{say("维护者会核对版本和依据，在原帖说明采纳、保留分歧或暂缺证据的原因。社区意见不能代替独立复核。没有 GitHub 账号也能在题目下整理意见，复制后交给邀请人。", "Maintainers check the version and evidence and explain the outcome in the thread. Comments do not establish independent review. Without GitHub, copy a note under a question and give it to a collaborator.")}</p>
          <p>{say("请只给公开网址和条款位置。不要上传协议全文、截图、账号、订单、聊天记录或内部资料。", "Share public links and locators only. Omit full terms, screenshots, account details, orders, messages and confidential material.")}</p>
          <a href="{self.href("contributors")}">{say("贡献者与署名规则", "Contributors and credit")} →</a></section>"""
        return page(title, body, self.locale, self.path, "contribute")

    def credits(self):
        self.path = route(self.locale, "contributors.html")
        say = self.say
        title = say("贡献者与署名", "Contributors and credit")
        cards = []
        for c in DATA["credits"]:
            if c.get("consent") is not True:
                raise ValueError("Only opted-in contributions can be listed")
            related = ""
            if "question" in c:
                qid = c["question"]
                if qid not in QUESTIONS:
                    raise ValueError("Unknown credit link")
                related = f' <a href="{self.question_link(qid)}">{h(qid)} →</a>'
            cards.append(f'<li><strong>{h(c["name"])}</strong> · {h(c[self.locale])}{related}</li>')
        people = ("<ul>" + "".join(cards) + "</ul>" if cards else
                  say("目前还没有获准展示的社区署名。", "No community credits have been approved for display yet."))
        body = f"""<div class="narrow-body"><header class="page-intro">
          <a href="{self.href('contribute')}">← {say("参与共建", "Contribute")}</a><h1>{title}</h1>
          <p class="lede">{say("指出误报和写出证明同样值得感谢。我们也记录线索、原文核对、翻译、产品说明、独立审阅和工具改进。", "Ruling out a false alarm counts as much as a proof. We also credit leads, source checks, translations, product guidance, independent review and tools.")}</p></header>
          <section class="join-note">{people}</section>
          <p>{say("网站默认不另行署名。想被列出，请在原帖写明同意、希望展示的名字或昵称及贡献内容。采纳后，维护者会把署名关联到相关问题。也可选择匿名或在原帖请求更正、撤回网站署名。", "We do not list names by default. Opt in on the original thread with a name or alias and a description. Accepted contributions link to the question. You can stay unlisted or request a correction or removal there.")}</p>
          <p>{say("GitHub 上的账号和公开发言仍然可见。如需匿名转述，请先和协作者约定范围。", "Public GitHub activity remains visible. Agree on what may be shared before using an intermediary.")}</p>
          <a href="{REPO_URL}/graphs/contributors">{say("查看仓库提交者", "Repository contributors")} ↗</a></div>"""
        return page(title, body, self.locale, self.path, "contribute")

    def options(self):
        s = self.say
        return {
            "owner": (s("企业", "Company"), {c["slug"]: h(c[self.locale]["name"]) for c in COMPANIES}),
            "topic": (s("专题", "Topic"), {r["slug"]: h(r[self.locale]["tag"]) for r in REPORTS}),
            "skill": (s("擅长什么", "Background"), {
                "reader": s("日常阅读", "Everyday reading"), "product": s("产品流程", "Products"),
                "law": s("条款解读", "Terms"), "lean": s("形式化", "Formal methods")}),
            "time": (s("预计耗时", "Time"), {
                "5": s("5 分钟", "5 min"), "30": s("30 分钟", "30 min"), "half": s("半天", "Half a day")}),
            "kind": (s("任务", "Task"), {
                "source": s("查依据", "Find sources"), "reading": s("辨含义", "Interpret"),
                "exception": s("找例外", "Check exceptions"), "example": s("举反例", "Test a case"),
                "model": s("建模型", "Model")}),
            "status": (s("复核进展", "Review"), {k: s(*v) for k, v in reviews.STATUS.items()}),
            "proof": (s("模型与证明", "Proof"), {
                "none": s("尚未建模", "Not modeled"), "model": s("仅有模型", "Model only"),
                "proof": s("附条件证明", "Proof under assumptions")}),
            "thread": (s("参与方式", "Where to reply"), {
                "yes": s("已有认领帖", "Existing thread"), "no": s("提交新复核", "New review")}),
        }

    def task(self, qid, options):
        s = self.say
        spec, research, q = TASKS[qid], QUESTIONS[qid], self.copy[qid]
        refs = research["rules"]
        keys = list(dict.fromkeys(rule_source(r) for r in refs))
        topic = TOPIC[qid]
        thread = spec.get("issue")
        values = dict(owner=" ".join(dict.fromkeys(self.company_for(k)["slug"] for k in keys)),
                      topic=topic["slug"], skill=spec["skill"], time=spec["time"], kind=spec["kind"],
                      status=reviews.status(qid), thread="yes" if thread else "no",
                      proof="proof" if research.get("theorems") else "model" if research.get("model") else "none")
        attrs = " ".join(f'data-{k}="{h(v)}"' for k, v in values.items())
        labels = {k: options[k][1][v] for k, v in values.items() if k != "owner"}
        versions = " / ".join(reviews.versions(qid))
        context = versions + " · " + ", ".join(f'{rid} ({RULES[rid]["article"]})' for rid in refs)
        path = self.question_link(qid)
        url = SITE_URL + route(self.locale, path)
        target = f'{qid} · {q["question"]} {url}'
        if thread:
            dest = f"{REPO_URL}/issues/{int(thread)}"
            action = s("去原帖认领或回复", "Claim or reply") + f" #{int(thread)}"
        else:
            dest = feedback_url(target, context)
            action = s("打开预填复核表", "Open prefilled form")
        scene = spec.get("scene")
        if scene and not set(scene["rules"]).issubset(refs):
            raise ValueError(f"Unrelated review source for {qid}")
        notes = "".join(
            f'<li>{h(self.rule_text(r))} <a href="{self.href("rules", r)}">'
            f'{self.article(r)} ↗</a></li>' for r in (scene["rules"] if scene else refs[:2]))
        verdicts = "".join(f"<option>{s(zh, en)}</option>" for zh, en in [
            ("找到补充依据", "Additional evidence"), ("可能漏了例外", "Missing exception"),
            ("有不同解释", "Alternative reading"), ("这可能是误报", "Possible false alarm"),
            ("现有依据支持分析", "Evidence supports this reading"), ("证据还不够", "Insufficient evidence"),
            ("有模型或反例建议", "Model or counterexample")])
        public = s("GitHub 公开可见。请勿粘贴个人信息、截图、内部资料或协议全文。", "GitHub is public. No personal data, screenshots, confidential material or full terms.")
        log = (f'<p><a href="{self.href("changes", qid)}">{s("查看修订记录", "Decision history")} →</a></p>'
               if reviews.history(qid) else "")
        return f"""<details class="review-task" id="{qid}" {attrs} data-task
          data-quick="{int(bool(scene))}" data-keywords="{h(FEATURES['keywords'].get(qid, ''))}">
          <summary><span class="kicker">{self.company_names(qid)} · {labels['topic']} · {labels['time']}</span>
          <strong>{h(q['question'])}</strong>
          <span class="task-meta">{labels['kind']} · {labels['skill']} · {labels['status']} · {labels['proof']}
          {f" · #{thread}" if thread else ""}</span></summary>
          <div class="task-content">
          <div><p>{h(scene[self.locale]) if scene else ""}</p>
          <h3>{s("从这几句读起", "Start with these rule notes")}</h3>
          <ul>{notes}</ul><p class="small-note">{s("以上是项目解读。点击条号核对原文。", "These are paraphrases. Follow the section links to check sources.")}</p>
          <a href="{path}">{s("读研究正文和完整依据", "Read the study and evidence")} →</a>
          {log}
          <details><summary>{s("协议版本与条款位置", "Versions and locators")}</summary>
          <p class="small-note" data-context>{h(context)}</p><div class="references">{self.rule_links(qid)}</div></details></div>
          <div><h3>{s("请帮忙查一件事", "What to check")}</h3><p>{h(q["follow_up"])}</p>
          <div data-editor hidden data-target="{h(target)}">
          <label>{s("你的判断", "Your view")}<select data-verdict><option value="">{s("请选择", "Choose one")}</option>{verdicts}</select></label>
          <label>{s("为什么？写下理由或公开依据", "Give a reason or public source")}
          <textarea rows="3" maxlength="1800" autocomplete="off" data-reason placeholder="{s("例如，假如用户还收到一条短信……", "What if the reader also received a text?")}"></textarea></label>
          <details class="check-opinion"><summary>{s("独立复核说明（可选）", "Independent review details (optional)")}</summary>
          <p>{s("请说明依据和仍有分歧的地方。复制后亲自检查，只有维护者核实并记录决定后才计入进度。", "Explain your sources and disagreements. Check before sharing. Maintainers must verify the evidence and record a decision before it counts.")}</p>
          <label>{s("参与过原分析吗？有何利益关系或工具辅助？是否同意公开转述？", "Prior involvement, interests, tool use and consent to public summary")}
          <textarea data-disclosure rows="2" maxlength="500" autocomplete="off"></textarea></label>
          <label>{s("定义、例外、时间和模型前提如何对应原文？", "Definitions, exceptions, timing and model assumptions")}
          <textarea data-mapping rows="3" maxlength="1400" autocomplete="off"></textarea></label>
          <p><a href="{self.href("review-guide")}" target="_blank" rel="noopener">{s("查看复核指南", "Review guide")} ↗</a></p>
          </details>
          <button type="button" class="button button-primary" data-prepare>{s("整理我的意见", "Prepare note")}</button>
          <div data-preview hidden><label>{s("待转交的文字", "Text to share")}<textarea rows="6" readonly></textarea></label>
          <button type="button" class="button button-outline" data-copy>{s("复制意见", "Copy note")}</button>
          <span role="status"></span></div></div>
          <p class="small-note">{public}</p>
          <a class="task-out" target="_blank" rel="noopener noreferrer" href="{dest}">{action} ↗</a></div></div></details>"""

    def queue(self):
        if TASKS.keys() != QUESTIONS.keys():
            raise ValueError("Review tasks and study questions differ")
        if any("status" in item for item in TASKS.values()):
            raise ValueError("Review progress must come from evidence")
        self.path = route(self.locale, "review.html")
        s = self.say
        title = s("公众复核中心", "Public review")
        options = self.options()
        filters = {}
        for key, (label, choices) in options.items():
            items = "".join(f'<option value="{h(v)}">{name}</option>' for v, name in choices.items())
            filters[key] = f'<label>{label}<select data-filter="{key}"><option value="">{s("全部", "All")}</option>{items}</select></label>'
        tasks = "".join(self.task(qid, options) for qid in sorted(
            TASKS, key=lambda q: ("issue" not in TASKS[q], list(options["time"][1]).index(TASKS[q]["time"]), q)))
        body = f"""<section data-review>
          <header class="page-intro join-head"><a href="{self.href("contribute")}">← {s("参与共建", "Contribute")}</a>
          <h1>{title}</h1>
          <p class="lede">{s("选一道熟悉的问题，找一句能改变判断的依据。已有认领帖可直接回复，也可以只做其中一步。", "Choose a familiar question. Find a clause that could change the answer. You can help with just one step.")}</p>
          <div class="review-actions"><button type="button" data-start hidden class="button button-primary">{s("随机试三题", "Try three at random")} →</button>
          <a href="{REPO_URL}/issues?q=is%3Aissue+label%3A%22help+wanted%22">{s("查看认领帖", "Task threads")} ↗</a>
          <a href="{self.href("review-guide")}">{s("独立复核指南", "Review guide")} →</a></div></header>
          <p class="review-hint">{s("意见仅在本页整理，离开前请复制。没有账号可转交给邀请人。有账号请粘贴到原帖或表单，确认后再公开。", "Notes stay on this page. Copy before leaving. Share with a collaborator or paste into GitHub and confirm there.")}</p>
          <div class="lookup review-filters" data-filters hidden>
          <label>{s("关键词", "Keyword")}<input type="search" placeholder="{s("试试“备份”", "Try “backup”")}"></label>
          {filters.pop("owner")}{filters.pop("topic")}{filters.pop("time")}
          <button type="button" data-clear>{s("重置", "Reset")}</button>
          <details><summary>{s("更多筛选", "More filters")} <span data-applied></span></summary>
          <div>{"".join(filters.values())}</div></details></div>
          <div data-count class="result-line" role="status"></div>
          <div id="round" hidden tabindex="-1">
          <div class="review-actions"><strong aria-live="polite"></strong>
          <button type="button" data-prev>{s("上一题", "Previous")}</button>
          <button type="button" data-next>{s("下一题", "Next")}</button>
          <button type="button" data-exit>{s("退出本轮", "Exit round")}</button></div>
          <p data-summary hidden>{s("本轮结束。可展开下方各题整理、复制或单独回复。跳过的问题无需填写。", "Round complete. Reopen a question below to prepare, copy or post its note. Skipped questions are optional.")}</p></div>
          <noscript>{s("可展开任一题直接到 GitHub 回复。随机三题和整理意见需要 JavaScript。", "Open a question to reply on GitHub. Random rounds and drafting need JavaScript.")}</noscript>
          {tasks}</section>"""
        return page(title, body, self.locale, self.path, "contribute")
