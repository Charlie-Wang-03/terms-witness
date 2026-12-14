"""Public participation paths. Only curated metadata enters the static site."""
import json

from .reading import QUESTIONS, Reader, read
from .site import REPO_URL, ROOT, h, page, route, safe_url

DATA = json.loads(read(ROOT / "web/review.json"))
THREADS = DATA["threads"]


def credit_line(locale, qid):
    names = [h(c["name"]) for c in DATA["credits"] if c.get("question") == qid and c.get("consent") is True]
    if not names:
        return ""
    label = "参与者" if locale == "zh-CN" else "Contributors"
    return f'<p class="small-note">{label} · {" · ".join(names)}</p>'


class Community(Reader):
    def landing(self):
        self.path = route(self.locale, "contribute.html")
        s = self.say
        title = s("参与贡献", "Contribute")
        repo = REPO_URL
        roles = [
            ("developers", s("GitHub 开源贡献者", "Open-source contributors"),
             s("维护可复现的模型与证明", "Maintain reproducible models and proofs"),
             s("从报告章节追溯相应的协议版本、条款声明与定理。可以补充形式化翻译、构造反例和对照、验证修订，也可以改进分析工具和证据索引。",
               "Trace a report section to its edition, clause declarations and theorems. Contribute translations into Lean, witnesses, controls, revision proofs, analysis tools or evidence indexes."),
             s("先查已有 Issue。涉及代码时，从 Fork 的独立分支提交草稿 PR。注明基线提交、改动文件、依赖变化、可复算命令和结果。只有建模思路时，可先提交模型建议。",
               "Check existing issues. Send code as a draft PR from a fork branch. Include the base revision, affected files, changed dependencies, commands and results. A model proposal can precede code."),
             [(repo+"/blob/main/CONTRIBUTING.md", s("阅读贡献指南","Contribution guide")),
              (repo+"/issues", s("查阅已有 Issue","Existing issues")),
              (repo+"/issues/new?template=model.yml", s("提交模型建议","Propose a model"))]),
            ("industry", s("企业相关岗位", "Company practitioners"),
             s("核实适用范围与执行机制", "Clarify scope and implementation"),
             s("产品、法务、合规、工程与运营人员可以核对签约主体、产品边界、条款版本和公开流程，指出模型遗漏的约束，或说明修订会影响哪些既有安排。",
               "Product, legal, compliance, engineering and operations teams can verify contracting entities, product boundaries, editions and public processes, identify missing constraints or assess the impact of proposed edits."),
             s("请提供可公开引用的官方文件、版本日期、条号及受影响的报告章节。分别说明条款约定、公开产品说明与拟议修改。注明本人身份关系及是否获授权代表企业。请勿提供内部流程文件、客户记录或未发布方案。",
               "Cite public official documents, edition dates, clauses and affected report sections. Distinguish terms, public product documentation and proposed changes. State your affiliation and whether you are authorized to speak for the company. Omit internal files, customer data and unpublished plans."),
             [(repo+"/issues/new?template=update.yml", s("说明版本变更","Report a change")),
              (repo+"/issues/new?template=review.yml", s("提交企业说明或勘误","Submit a clarification"))]),
            ("professionals", s("法律及其他行业从业者", "Legal and other domain professionals"),
             s("独立审查解释与推论", "Review interpretations and inferences"),
             s("从专业领域出发，核对规则的地域、主体、权利性质、效力顺序和例外。说明哪些行业事实会影响模型前提，哪些结论仍缺乏支撑。无需编写 Lean。",
               "Review jurisdiction, parties, legal relations, priority and exceptions. Identify domain facts that affect assumptions or leave a conclusion unsupported. Lean experience is optional."),
             s("请标明待核对的论点、原文定位、替代解释及结论会如何改变。说明复核日期、是否参与原研究、利益关系与工具使用情况。执业保密材料和未经同意的真实个案不得公开。",
               "Identify the claim, passage, alternative reading and resulting change. State the review date, involvement in the original work, interests and tool use. Keep privileged material and private cases out of public submissions."),
             [(self.href("review-guide"), s("独立复核指南","Independent review guide")),
              (repo+"/issues/new?template=review.yml", s("提交专业审查意见","Submit a review"))])
        ]
        nav = "".join(f'<a href="#{key}">{label} ↓</a>' for key,label,*_ in roles)
        sections = []
        for key, label, heading, scope, deliverable, actions in roles:
            links = "".join(f'<a href="{h(url)}">{text} {"↗" if url.startswith("https://") else "→"}</a>'
                            for url, text in actions)
            sections.append(f"""<section id="{key}" class="role-path">
              <h2>{label}</h2><div><h3>{heading}</h3><p>{scope}</p><p>{deliverable}</p>
              <div class="review-actions">{links}</div></div></section>""")
        body = f"""<header class="page-intro"><p class="overline">Lean4Terms</p><h1>{title}</h1>
          <p class="lede">{s("开源贡献者维护形式化工具与证明，企业人员核实规则及流程，法律和行业从业者审查解释与影响。三方的工作围绕同一份协议版本和报告论点展开。","Contributors maintain the formal tools and proofs. Company teams clarify rules and processes. Legal and domain professionals assess interpretation and impact. All three work from the same edition and report claim.")}</p>
          <nav class="review-actions">{nav}</nav></header>{"".join(sections)}
          <section id="safety" class="role-path"><h2>{s("公开边界与处理流程","Disclosure and review")}</h2><div>
          <p>{s("GitHub 上的 Issue 和草稿 PR 均公开。请只提交有权公开的原创内容、公开链接和必要的条款定位，注明来源、工具协助及利益关系。不要上传协议全文、截图、个人信息、凭据或保密资料。项目自身的安全问题请走私密渠道。","GitHub issues and draft PRs are public. Share only material you may publish, with sources, public links, precise locations and disclosure of assistance and interests. Do not upload full texts, screenshots, private information, credentials or confidential material. Report project security issues privately.")}</p>
          <p>{s("维护者核实版本与依据，复算受影响的推导，记录采纳、修订、保留分歧或待补证的理由。企业说明、独立人审和技术验证分别记录。网站署名须另行取得同意。","Maintainers check the edition, reproduce affected results and document decisions or open questions. Company statements, independent reviews and technical checks are recorded separately. Website credit requires explicit consent.")}</p>
          <div class="review-actions"><a href="{repo}/security/advisories/new">{s("私密报告安全问题","Private security report")} ↗</a>
          <a href="{self.href("changes")}">{s("修订记录","Decision history")}</a>
          <a href="{self.href("contributors")}">{s("贡献者与署名","Credits")}</a></div></div></section>"""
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
        people = "<ul>" + "".join(cards) + "</ul>" if cards else ""
        body = f"""<div class="narrow-body"><header class="page-intro">
          <a href="{self.href('contribute')}">← {say("参与贡献", "Contribute")}</a><h1>{title}</h1>
          <p class="lede">{say("指出误报和写出证明同样值得感谢。我们也记录线索、原文核对、翻译、产品说明、独立审阅和工具改进。", "Ruling out a false alarm counts as much as a proof. We also credit leads, source checks, translations, product guidance, independent review and tools.")}</p></header>
          <section class="join-note"><h2>{say("发起与维护", "Project leadership")}</h2>
          <p><a href="https://github.com/Charlie-Wang-03">@Charlie-Wang-03</a> · {say("项目发起人，负责协议建模、证明工具与研究报告。", "Founder and maintainer working on agreement models, verification tools and research reports.")}</p>
          <a href="{REPO_URL}/blob/main/GOVERNANCE.md">{say("维护职责与交接", "Governance and handoffs")} ↗</a></section>
          <h2>{say("社区贡献", "Community contributions")}</h2>{people}
          <p>{say("网站默认不另行署名。想被列出，请在原帖写明同意、希望展示的名字或昵称及贡献内容。采纳后，维护者会把署名关联到相关问题。也可选择匿名或在原帖请求更正、撤回网站署名。", "We do not list names by default. Opt in on the original thread with a name or alias and a description. Accepted contributions link to the question. You can stay unlisted or request a correction or removal there.")}</p>
          <p>{say("GitHub 上的账号和公开发言仍然可见。如需匿名转述，请先和协作者约定范围。", "Public GitHub activity remains visible. Agree on what may be shared before using an intermediary.")}</p>
          <a href="{REPO_URL}/graphs/contributors">{say("查看仓库提交者", "Repository contributors")} ↗</a></div>"""
        return page(title, body, self.locale, self.path, "contribute")
