"""Public research method. Use the generic definitions compiled by the project."""
from lean4terms.site import ROOT, REPO_URL, h


def source_block():
    engine = (ROOT / "research/repair/Engine.lean").read_text(encoding="utf8")
    norm = engine[engine.index("structure Norm where"):engine.index("def opposite")]
    match = engine[engine.index("def opposite"):engine.index("/-- Record actual pairs")]
    return h(norm.strip()), h(match.strip())


def lesson(s, experiments):
    norm, match = source_block()
    steps = []

    def step(anchor, title, content):
        steps.append((anchor, title, content))

    step("capture", s("确定条款及其适用范围", "Establish scope and provenance"), f"""
      <p>{s("先找可能失去的钱、服务或救济。查相反裁判和正常使用的反例，区分当事人请求、法院认定、签约文字和实际执行。判决节录只能支持其中可见的条款。若没有判例，可从不可逆后果反推必要步骤，再寻找足以阻断它的例外。","Start with the money, service or remedy at risk. Look for contrary decisions and ordinary uses. Separate allegations, findings, agreed terms and observed behavior. A court extract supports only the terms it records. Without a case, work back from an irreversible outcome and look for exceptions.")}</p>
      <p>{s("研究从一个可以被推翻的判断开始。它涉及谁的权利或义务？哪个行为、对象和时间点决定结果？我们先限定产品、主体、地区与版本，再沿定义、例外、引用和优先条款追查相关文件。只有明确的适用依据才能把两份协议放在一起。","Start with a claim that could be wrong. Identify whose rights or duties are at stake and which act, object and time matter. Trace definitions, exceptions, references and priority rules across editions. Combining agreements requires evidence that both apply.")}</p>
      <p>{s("官方文件的发布、更新、生效和查阅时间分别记录。我们为原始响应和提取文本分别计算摘要，给段落标注位置。这样，复核者能查明一项判断究竟依据哪一版文字，版本变化后也能找到受影响的推导。","Record publication, revision, effective and observation dates separately. Separate hashes for the raw response and extracted text, together with passage locations, allow reviewers to trace a claim to its edition and identify affected reasoning after a change.")}</p>""")

    step("interpret", s("把自然语言译成 Lean 规则", "Translate the text into Lean"), f"""
      <p id="glossary">{s("研究者逐项拆出行为主体、相对方、动作、对象、触发条件与例外，区分许可、义务、禁止、权力和请求权。每种解释都要回答两个问题：哪些事实让规则生效，哪些事实让它不适用？没有材料确认的事实保留为未知。合理的竞争性解释分开建模。","Researchers separate actors, counterparties, actions, objects, conditions and exceptions. Permissions, duties, prohibitions, powers and claims have distinct meanings. For each interpretation, specify what activates the rule and what excludes it. Preserve unknown facts and model competing readings separately.")}</p>
      <p>{s("共用语义规定这些概念怎样运算。各产品的协议模块把条款写成 Lean 声明，绑定原文位置。分析模块再提出待证命题。跨条款研究时，先把主体、行为、对象、地区与时点对齐，再把各规则在同一组事实下的适用结果交给检查程序。","Shared semantics define how these concepts behave. Agreement modules bind Lean declarations to passages. Analysis modules state the properties to test. Before comparing rules, align the actor, action, object, jurisdiction and time, then evaluate both rules on the same facts.")}</p>
      <details class="proof-note"><summary>{s("查看修订引擎接收的规则结构", "Inspect the repair engine’s rule representation")}</summary>
      <pre><code>{norm}</code></pre>
      <p>{s("这是对齐之后传入扫描器的记录。前两项保留文件和条款定位，后两项分别是规范类型与当前适用状态。完整适用条件仍由上游协议模型计算。","This is the record passed to the scanner after alignment. It retains the document, location, kind and current applicability. The upstream model evaluates the full conditions.")}</p></details>""")

    step("search", s("搜索组合后才会出现的问题", "Search for gaps between rules"), f"""
      <p>{s("先写明希望规则共同保证的性质，再寻找它失效的条件。不同问题需要不同的工具。","Define the property the rules should jointly guarantee. Then search for conditions under which it fails. The choice of tool depends on the question.")}</p>
      <dl class="method-defs">
       <dt>{s("规则冲突", "Rule conflicts")}</dt><dd>{s("扫描器逐对检查同时生效、方向相反的规则，保留相遇的具体条款。接着单独核对优先依据，区分已有裁决、相互争夺优先和依据不足。","A scanner records pairs of active, opposing rules. A separate priority check distinguishes settled outcomes, competing priorities and missing evidence.")}</dd>
       <dt>{s("解释歧义与遗漏", "Ambiguity and omissions")}</dt><dd>{s("固定其余事实，只替换一种解释或一项例外。结论翻转时，回查究竟是哪一个限定语改变了权利范围。","Hold other facts fixed and change one reading or exception. When the result flips, trace it to the phrase that changed the scope.")}</dd>
       <dt>{s("证据与程序缺口", "Evidence and procedure")}</dt><dd>{s("在模型中寻找可见记录相同、实际结论不同的两条路径。若两条路径都可行，仅凭这些记录就无法可靠区分结果。","Look for two admissible histories with identical observations and different outcomes. If both exist, those observations alone cannot determine the result.")}</dd>
      </dl>
      <details class="proof-note"><summary>{s("查看 Lean 如何判定规则对立", "Inspect the Lean conflict predicate")}</summary>
      <pre><code>{match}</code></pre>
      <p>{s("这段代码只标记两条规则都确定生效且类型相反的组合。它不会把未知当成肯定，也不决定谁优先。另有定理核对扫描结果与这项判定条件是否一致。","Both rules must be active and their kinds must oppose each other. Unknowns do not count as affirmative. This predicate does not decide priority. A separate theorem characterizes membership in the scan.")}</p>
      <a href="{REPO_URL}/blob/main/research/repair/Engine.lean">{s("核对引擎源码", "Inspect the engine source")} ↗</a></details>
      <p>{s("有些问题适合有限枚举，有些交给 Z3 约束求解器，有些直接在 Lean 中构造反例。求解器给出的候选输入要经独立重放。限定范围内没有找到反例，仍不能宣称一般性质成立。","Some questions use finite enumeration or the Z3 constraint solver. Others admit a direct Lean construction. Solver candidates require independent replay. A bounded search without a counterexample does not establish a general theorem.")}</p>""")

    step("worked", s("用边界情形判断影响范围", "Test the reach of a finding"), f"""
      <p>{s("发现候选问题后，先核实所有前提能否同时成立，再缩小到足以改变结果的一组事实。每个反例都要经受反向检验。","First verify that all premises can hold together. Reduce the candidate to facts sufficient to change the result and test it against controls.")}</p>
      <div class="sheet" tabindex="0"><table><thead><tr><th>{s("检验方式","Test")}</th><th>{s("希望查明的事实","Question")}</th></tr></thead><tbody>
      <tr><td>{s("单项对照","Matched controls")}</td><td>{s("只改变一个条件，问题是否消失？哪些其他理由仍能独立导出同一结果？","Does changing one condition remove the problem? Can another rule still produce it?")}</td></tr>
      <tr><td>{s("边界与顺序","Boundaries and order")}</td><td>{s("在临界点之前、当时和之后，或交换两项操作的先后，哪些路径可达？","Which outcomes remain reachable before, at and after a threshold, or when the order of operations changes?")}</td></tr>
      <tr><td>{s("最强反驳","Strongest objection")}</td><td>{s("补入最有利的例外、优先依据或缺失证据，原结论是否应当收窄或撤回？","Would a stronger exception, priority rule or additional evidence narrow or defeat the claim?")}</td></tr>
      </tbody></table></div>
      <p id="limits">{s("据此区分受影响的主体、权利、持续时间、可逆性和救济机会。报告会分别说明哪些后果在模型中可能发生，哪些在给定条件下无法避免。现实发生率、实际损失和法律责任需要其他证据。","Assess affected parties, rights, duration, reversibility and opportunities for redress. Separate possible outcomes from unavoidable ones under stated premises. Frequency, actual harm and liability need additional evidence.")}</p>""")

    step("prove", s("证明结论，再检验修订", "Prove the claim and test revisions"), f"""
      <p>{s("候选反例要回到 Lean，检查它确实满足前提并推翻目标命题。若要把结论推广到一类输入，就另写带有明确量词和假设的定理，由 Lean 内核检查证明。推导依赖的条款与公理也要核对。","Lean checks that a witness satisfies the premises and defeats the claim. A generalization requires a separately stated theorem with explicit assumptions and quantifiers. The kernel checks its proof. Clause and axiom dependencies are audited separately.")}</p>
      <p>{s("修订后，用同一批输入重跑新旧规则。逐项确认原问题是否消失、是否引入新冲突、原本不受影响的权利是否改变、已有明确优先结果是否保留，以及未知事实是否被擅自补全。只比较冲突总数会漏掉权利变化。","Replay the same inputs before and after a proposed edit. Check the original defect, new conflicts, unaffected rights, established priority decisions and unresolved facts. Comparing totals alone can hide a change in rights.")}</p>""")

    step("review", s("把证据组织成报告", "Turn evidence into reports"), f"""
      <p>{s("每项判断归入一篇报告的具体章节。正文说明制度背景、条款依据、关键推导、影响与反驳条件，并列出修订建议和仍须补证的事实。排除误报也要交代使反例失效的那条依据。","Each finding belongs to a section of one report. Explain the textual basis, reasoning, impact, objections, proposed revision and missing evidence. For a false positive, identify what invalidated it.")}</p>
      {report_forms(s)}
      <p>{s("证明通过只说明结论在给定模型中成立。原文解释是否可靠、是否需要专业法律复核、是否批准发布，分别记录。","A proof holds within its model. Interpretation review, professional legal assessment where needed, and publication approval are recorded separately.")}</p>""")

    nav = "".join(f'<a href="#{key}">{title}</a>' for key, title, _ in steps)
    body = "".join(f'<section id="{key}"><h2>{title}</h2>{content}</section>' for key, title, content in steps)
    return f"""<header class="issue-intro" id="start"><div class="rubric">{s("研究方法","Research method")}</div>
      <h1>{s("从协议原文到研究报告","From contract text to research report")}</h1>
      <p>{s("我们研究多条规则共同适用时，哪些承诺仍然成立，哪些权利可能落空。研究者负责解释条文，程序搜索反例，Lean 检查推导。最后还要回到原文，核实模型有没有遗漏决定性的条件。","We examine which commitments survive when rules interact. Researchers interpret the text, programs search for counterexamples and Lean checks proofs. Reviewers return to the text to look for missing conditions.")}</p></header>
      <div class="method-lesson"><aside><nav class="process-nav">{nav}</nav></aside><article class="manuscript">{body}</article></div>
      <details id="experiments" class="method-library"><summary>{s("方法与实验档案","Methods and experiments archive")}</summary>
      <p>{s("按研究方法查阅技术报告，具体试验和结论见各篇正文。","Browse technical reports by method. Each report contains its own experiments and results.")}</p>{experiments}</details>"""


def report_forms(s):
    return f"""<dl class="method-defs">
       <dt>{s("企业综合报告","Company review")}</dt><dd>{s("以一家企业为单位，梳理旗下不同产品的协议关系，追踪权利、责任和控制如何跨产品转移。","Map agreements across one company’s products and trace how rights, responsibilities and control move between them.")}</dd>
       <dt>{s("企业专项报告","Focused company study")}</dt><dd>{s("聚焦一家企业内的特定产品或制度问题，深入核对相关条款、反例、影响边界和修订方案。","Investigate a product or a specific issue within one company, its counterexamples, impact and possible revisions.")}</dd>
       <dt>{s("专题报告","Comparative study")}</dt><dd>{s("围绕同一个问题建立共同检验标准，横向比较不同企业。逐一说明适用条件和不可比之处，再判断有无共同缺口。","Define a common test for one question across companies. Explain differences in scope before identifying any shared gap.")}</dd>
      </dl>"""
