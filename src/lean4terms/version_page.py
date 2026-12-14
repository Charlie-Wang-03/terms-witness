"""Public reading path for the US Microsoft comparison."""
from . import history, reviews
from .reading import RULES
from .publications import INDEX
from .site import REPO_URL, h, page, safe_url, source_anchor


def render(reader, comparison):
    s, href = reader.say, reader.href
    pair = history.PAIR
    old, new, policy = history.documents(pair)
    title = s("微软奖励计划的年度限额 · 版本对照", "Microsoft Rewards annual limits by edition")
    body = reader.start("versions", title, s(
        "微软美国英文版服务协议把年度上限分成两档。同一年的兑换记录，按哪一版会超额？",
        "The US Microsoft Services Agreement moved from one annual limit to two. Try the same redemptions under both editions."))
    body += f"""<article class="log-entry editions">
      <p class="kicker">{s("企业专项研究 · 第 14.m.ix 条 · 研究草稿", "Company study · §14.m.ix · Research draft")}</p>
      <h2>{s("假设一年用了 60 万分", "Suppose you redeemed 600,000 points in a year")}</h2>
      <p>{s("全换自营，旧版超额，新版在限内。全换授权第三方，默认仍超额。下方按自然年分别累计，假设没有特殊提额。", "All Microsoft purchases exceed the old cap but fit the new one. All authorized third-party purchases still exceed the default. We count each category separately in one calendar year without increases.")}</p>
      <section data-limits hidden>
        <div class="limit-pair">
          <label>{s("微软自营（分）", "Microsoft (points)")}<input type="number" min="0" step="1" required value="600000"></label>
          <label>{s("授权第三方（分）", "Authorized third parties (points)")}<input type="number" min="0" step="1" required value="0"></label>
        </div>
        <div class="limit-pair" aria-live="polite">
          <div>2025 · {s("合计最多 55 万", "550,000 combined")}<output></output></div>
          <div>2026 · {s("分别为 155 万、55 万", "1,550,000 and 550,000")}<output></output></div>
        </div>
      </section>
      <p>{s("这只检验年度额度。实际提额、年中换版时怎样结转、商品资格都需另查。", "This tests annual limits only. Increases, midyear carryover and offer eligibility need separate evidence.")}</p>
      <a href="{reader.question_link("Q32")}">{s("为什么总数不够用？看例子和改写证明", "Why totals can mislead · Analysis and proof")} →</a>
      <h2>{s("哪些字变了？", "What changed?")}</h2>
      <p>{s("以下是选段对照，未逐句比较全文。", "These are selected passages, not a full redline.")}
      <a href="{safe_url(pair["updates"])}">{s("微软变更说明", "Microsoft’s summary")} ↗</a></p>"""
    delta = comparison["changes"]
    rows = [
        ("M24", s("改写 · 积分兑换", "Revised · Rewards"),
         s("旧版只看年度总数。新版区分兑换对象，还允许微软提高限额。", "The combined limit gives way to category limits that Microsoft can increase.")),
        ("scope", s("新增 · 适用范围", "Added · Scope"),
         s("引言补入引用本协议的其他微软消费产品、网站和服务。具体产品仍要查它引用了什么。", "The introduction now includes other Microsoft consumer products, sites and services referring to these terms. Check the actual reference.")),
        ("digital", s("删除 · 数字商品", "Removed · Digital goods"),
         s("第 14.j 条的举例去掉了 Microsoft Groove。服务清单仍有相关名称，不能推定全文删除。", "Section 14.j drops Microsoft Groove from its examples. Related names still appear in the service list.")),
        ("M04", s("仅排版 · 账号活动", "Layout only · Account activity"),
         s("第 4.a.ii 条选段换行不同。合并空白后，登录要求和指向活动政策的文字相同。", "Line breaks differ in §4.a.ii. After folding whitespace, the sign-in wording and policy reference match."))]
    for key, label, note in rows:
        a, b = (pair["context"][key] if key in pair["context"]
                else (pair["prior_ranges"][key], RULES[key]))
        body += f"""<section id="{key}"><h3>{label}</h3><p>{note}</p>
          <a href="{safe_url(old["official_url"])}#page={a["page"]}">{s("旧版第", "Old, p.")} {a["page"]}{s(" 页", "")} ↗</a> ·
          <a href="{safe_url(new["official_url"])}">{s("新版原文", "New edition")} ↗</a>
          <details><summary>{s("两版原文位置", "Text ranges")}</summary>
          <p>{s("按提取文本的字符计，从零开始，不含终点。", "Zero-based character ranges in extracted text, end excluded.")}</p>
          <p>2025 [{a["start"]}, {a["end"]}) <code>{h(a["span_sha256"])}</code></p>
          <p>2026 [{b["start"]}, {b["end"]}) <code>{h(b["span_sha256"])}</code></p></details></section>"""
    counts = list(delta.values())
    unchanged, layout = counts.count("same"), counts.count("layout")
    body += f"""<h2>{s("哪些判断需要重看？", "Which readings need another look?")}</h2>
      <p>{s(f"逐条追溯 {len(delta)} 条服务协议解读。{unchanged} 条原样匹配，{layout} 条仅空白不同。另有 Xbox 大小写变化，没有问题引用那一条。引言和数字商品两处另作背景比较。", f"Of {len(delta)} agreement notes, {unchanged} match exactly and {layout} differ only in spacing. Xbox capitalization also changed in a passage no question uses. Scope and digital goods are separate context checks.")}</p>"""
    for qid, entry in INDEX.items():
        if entry["analysis"] not in comparison["recheck"]:
            continue
        item = comparison["recheck"][entry["analysis"]]
        body += f"""<section><h3>{s(*reviews.STATUS[reviews.status(qid)])} · {h(reader.copy[qid]["question"])}</h3>
          <p>{s("项目复算发现，旧版自营超额的例子在新版失效。独立复核要查两档是否分别累计，有没有额外的合并限制。", "The old over-limit example for Microsoft purchases no longer works under the split reading. Check whether a combined cap applies as well.")}</p>
          <a href="{href("contribute", "industry")}">{s("提供版本依据", "Supply edition evidence")} →</a>
          <details><summary>{s("从规则追到改写", "Trace the proposed change")}</summary>
          {reader.rule_links(qid)}<p>{h(item["model"])} · {h(", ".join(item["claims"]))}</p>
          <a href="{reader.question_link(qid)}">{s("改写检验", "Proposed change")} · {h(", ".join(item["rewrites"]))} →</a></details></section>"""
    body += f"""<p><a href="{reader.question_link("Q31")}">{s("发到停收邮箱的通知", "Warning sent to a blocked inbox")}</a> ·
      {s("五条依据的措辞一致。若唯一渠道被拦且只要求发出，两版都能构造出没有收到通知却符合处置条件的例子。若要求收到，两版都能排除。", "All five passages match after spacing changes. A blocked sole channel still gives a counterexample under a send-only reading in both editions. Requiring receipt rules it out in both.")}</p>
      <p><a href="{reader.question_link("Q13")}">{s("订阅到期后的登录期限", "Sign-in after subscription expiry")}</a> ·
      {s("相关主协议选段未见措辞变化。只有一份账号活动政策快照，无法倒推 2025 年当时的例外。已有自查记录保留。", "The cited agreement wording matches. A single activity policy capture cannot establish the exceptions in 2025. The editorial record stands.")} <a href="{href("changes","Q13")}">{s("查看记录", "Decision")} →</a></p>
      <h2>{s("把日期对上", "Check the dates")}</h2>
      <p>{s("按标明的生效日划分比较区间。留存日期只说明何时取得文件，不判断某笔交易适用哪一版。", "Intervals use stated effective dates. Capture dates show when we obtained the files. Which edition governed a transaction remains open.")}</p>"""
    for v, name, end in [(old, s("服务协议 · 旧版", "Agreement · earlier"), new["effective_on"]),
                         (new, s("服务协议 · 新版", "Agreement · later"), None),
                         (policy, s("关联账号活动政策", "Linked activity policy"), None)]:
        until = s("至 " + end + " 前", "until " + end + " (exclusive)") if end else s(" · 结束日未知", " · end unknown")
        body += f"""<section id="{h(v["id"])}"><h3><a href="{safe_url(v["official_url"])}">{name} ↗</a></h3>
          <p>US · EN · {s("生效", "Effective")} {h(v["effective_on"])} {until}</p>
          <p>{s("发布", "Published")} {h(v["published_on"])} · {s("更新", "Updated")} {h(v["last_updated_on"]) if v["last_updated_on"] else s("未另标", "unspecified")} · {s("留存", "Captured")} {h(v["observed_at"][:10])}</p>
          <details><summary>{s("版本标签与核验信息", "Edition and checksums")}</summary>
          <p>{h(v["id"])}</p><p>{s("原文件", "Raw")} SHA-256 <code>{h(v["raw_sha256"])}</code></p>
          <p>{s("提取文本", "Extracted")} SHA-256 <code>{h(v["normalized_sha256"])}</code></p></details></section>"""
    return page(title, body + f"""<p><a href="{REPO_URL}/tree/main/research/versions">{s("核对全部位置与方法", "All ranges and method")} ↗</a> ·
      <a href="{href("sources", source_anchor(policy["id"]))}">{s("政策节选", "Policy excerpts")} →</a></p></article>""",
                reader.locale, reader.path, "progress")
