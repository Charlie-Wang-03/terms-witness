"""Source and case bindings shared by the China checks, reports and bilingual site."""
import json
import re
from .corpus import ROOT, digest, extract

HERE = ROOT / "research/china-platforms"
OFFICIAL_HOSTS = {"taobao": "terms.alicdn.com", "wechat": "weixin.qq.com", "douyin": "www.douyin.com"}


MODULES = {
    "Taobao": "Lean4Terms/Corporations/Alibaba/Taobao/CN/ServiceAgreement/Effective20250902Ha381792e/Taobao.lean",
    "WeChat": "Lean4Terms/Corporations/Tencent/WeChat/CN/License/Observed20261211H1c2f271f/WeChat.lean",
    "Douyin": "Lean4Terms/Corporations/ByteDance/Douyin/CN/UserAgreement/Effective20260220H12e8d0a1/Douyin.lean"
}


def load():
    return json.loads((HERE / "evidence.json").read_text(encoding="utf-8"))


def check_sources(record, full=False):
    versions, passages, cases = record["source_versions"], record["passages"], record["cases"]
    for rows in (versions, passages, cases):
        if not rows or len({row["id"] for row in rows}) != len(rows):
            raise ValueError("missing or duplicate China research records")
    by_id = {v["id"]: v for v in versions}
    if any(v["id"] != v["service"] + "-cn-" + v["raw_sha256"][:16]
           or not re.fullmatch(r"[a-z0-9_-]+", v["service"]) for v in versions):
        raise ValueError("invalid China version ID")
    passages_by_id = {p["id"]: p for p in passages}
    for case in cases:
        if not re.fullmatch(r"[a-z0-9_-]+", case["id"]) or not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", case["lean_module"]):
            raise ValueError("invalid research case or Lean module")
        ids = case["passage_ids"]
        if (not ids or len(ids) != len(set(ids)) or not case["query_ids"]
                or any(i not in passages_by_id or passages_by_id[i]["source_version_id"] != case["source_version_id"] for i in ids)):
            raise ValueError("missing or mismapped research evidence: " + case["id"])
    if ({c["source_version_id"] for c in cases} != set(by_id)
            or {i for c in cases for i in c["passage_ids"]} != set(passages_by_id)):
        raise ValueError("unlinked China source or excerpt")
    if {v["service"] for v in versions} != set(OFFICIAL_HOSTS):
        raise ValueError("China source catalog coverage differs")
    if set(MODULES) != set(modules(record)):
        raise ValueError("China Lean module coverage differs")
    for v in versions:
        host = OFFICIAL_HOSTS.get(v["service"])
        if not host or not all(v[k].startswith("https://" + host + "/") for k in ("official_url", "retrieval_url")):
            raise ValueError("official source host mismatch")
        if v["language"] != "zh-CN" or v["country_version"] != "CN":
            raise ValueError("source locale mismatch")
        if any(not re.fullmatch(r"[0-9a-f]{64}", v[k]) for k in
               ("raw_sha256", "normalized_sha256")):
            raise ValueError("source digest malformed")
        if v["id"] == "wechat-cn-1c2f271f23ae9484" and any(v[k] is not None for k in
                                            ("published_on", "effective_on", "last_updated_on")):
            raise ValueError("unlabeled WeChat date must remain unknown")
        if full:
            cache = ROOT / ".cache/sources" / (v["id"] + ".html")
            raw = cache.read_bytes()
            normalized = extract(raw).encode("utf-8")
            if (len(raw), digest(raw), len(normalized), digest(normalized)) != (
                v["raw_bytes"], v["raw_sha256"],
                v["normalized_bytes"], v["normalized_sha256"]
            ):
                raise ValueError("private capture differs: " + v["service"])
            text = normalized.decode("utf-8")
            for p in passages:
                if p["source_version_id"] == v["id"] and text[p["start"]:p["end"]] != p["excerpt"]:
                    raise ValueError("clause locator differs: " + p["id"])
    for p in passages:
        if (p["source_version_id"] not in by_id or not p["clause"] or not p["excerpt"]
                or p["start"] < 0 or p["end"] - p["start"] != len(p["excerpt"])):
            raise ValueError("unmapped passage")
        if digest(p["excerpt"].encode("utf-8")) != p["excerpt_sha256"]:
            raise ValueError("passage digest differs: " + p["id"])
    return {"status": "passed", "versions": len(versions), "passages": len(passages),
            "full_private_capture_checked": full}


def modules(record):
    return sorted({case["lean_module"] for case in record["cases"]})


def theorem_names(module):
    source = (ROOT / MODULES[module]).read_text(encoding="utf-8")
    if re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|extern)\b", source):
        raise ValueError("forbidden Lean construct: " + module)
    names = set(re.findall(r"^\s*theorem\s+(\w+)", source, re.M))
    audited = re.findall(r"^#print axioms Lean4Terms\.Research\." + module + r"\.(\w+)$", source, re.M)
    if not names or names != set(audited) or len(audited) != len(names):
        raise ValueError("theorem audit coverage differs: " + module)
    return names
