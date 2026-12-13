"""Translate single actions into event and resource types, never a list of answers."""
import re

from . import studies
from .studies import require

# A delivered event requires a channel step. Local events require no such assumption.
EVENTS = {
    "举报": [("收到举报", True)],
    "投诉": [("收到举报", True)],
    "发起侵权通知": [("发起通知", False), ("收到侵权通知", True)],
    "提交反通知": [("发起反通知", False), ("收到反通知", True)],
}
TAGS = {
    "basis": {"具有原创或合法授权", "具有原权或合法授权"},
    "onward": {"再许可", "多层再许可", "分许可"},
}


# No login (or no use) precludes a joint session in the same complete interval.
IMPLIES = [("连续未登录", "未联合登录使用"), ("连续未使用", "未联合登录使用")]


# Search hints only. Matching words do not establish identity of two resources.
HINTS = {"object": "账号|软件|信息|内容|作品|数据|组件|素材|文件|输出|输入",
         "purpose": "用途|商用|个人版|推广|广告|研究|分享|宣传",
         "period": "立即|及时|连续|期间|期限|生效|个月|事前|事先",
         "channel": "登录|邮箱|客户端|官网|浏览器|第三方|云盘"}


def facets(r):
    text = " ".join([r["action"], *r["required"], *r["any_of"], *r["excluded"]])
    return {axis: sorted(set(re.findall(pattern, text))) for axis, pattern in HINTS.items()}


def project(docs):
    rules, refs, pending, editions, profiles = [], [], [], [], []
    catalog = {v["version_id"]: k for k, v in studies.CATALOG.items()}
    for e, d in enumerate(docs):
        path = catalog[d["version"]]
        service, stamp = path.rsplit("/", 1)
        require(d["checked"] and d["module"] == "Lean4Terms.Corporations." +
                path.replace("/", ".") + ".Agreement", "Unbound agreement")
        lineage = (service, d["operator"])
        editions.append(dict(version=d["version"], service=service, operator=d["operator"],
                             region=service.split("/")[2], module=d["module"]))
        profiles.append(dict(lineage=next(i for i, p in enumerate(editions)
                                          if (p["service"], p["operator"]) == lineage),
                             effective=stamp[9:17] if stamp.startswith("Effective") else None))
        for c in d["clauses"]:
            source = {k: c[k] for k in ("locator", "symbol", "start", "end", "sha256", "scope_hint",
                                        "parents", "needs")}
            if not c["rules"] or c["scope_hint"] != "personal_candidate":
                pending.append(dict(**source, edition=e, size=len(c["rules"]),
                                    reason=c["reason"] or c["scope_hint"]))
                continue
            for j, r in enumerate(c["rules"]):
                if {r["actor"], r["counterpart"]} & {"minor", "guardian", "organization"} or (
                        set(r["required"]) & {"未成年", "青少年", "企业版"}):
                    pending.append(dict(**source, edition=e, offset=j, size=1,
                                        reason="non_personal_guard_or_actor"))
                    continue
                roles = [tag for tag, names in TAGS.items() if r["action"] in names]
                refs.append(dict(**source, edition=e, offset=j))
                # Unspecified dimensions are existential co-reference hypotheses per slice.
                rules.append(dict(**r, edition=e, facets=facets(r), roles=roles, emits=EVENTS.get(r["action"], []),
                                  implies=[(a, b) for a, b in IMPLIES if a in
                                           r["required"] + r["excluded"] + r["any_of"]],
                                  object="item", channel="channel", purpose="purpose", period="tick"))
    require(rules and len(set(d["version"] for d in docs)) == len(docs), "Invalid editions")
    return rules, profiles, dict(editions=editions, refs=refs, pending=pending)
