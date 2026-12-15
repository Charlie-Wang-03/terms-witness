"""Approved origins for the main version catalog. Never infer trust from a capture."""
import re
from urllib.parse import urlsplit

from lean4terms import studies
from lean4terms.studies import require

LANGUAGES = {"CN": "zh-CN", "US": "en"}
HTML = "htmlparser_text_nfc_v1"
DOM = "rendered_htmlparser_text_nfc_v1"
EXTRACTORS = {HTML, DOM, "feishu_embedded_text_v1", "hongguo_document_v1"}


def host(url):
    parsed = urlsplit(url)
    require(url.startswith("https://") and not re.search(r"[\s\\\x00-\x1f\x7f]", url)
            and re.fullmatch(r"(?:[a-z0-9][a-z0-9-]*\.)+[a-z]{2,}", parsed.netloc),
            "Expected an exact HTTPS origin")
    return parsed.netloc


def check(path, version, policy):
    """Direct reads require the same URL. A redirect needs its exact reviewed pair."""
    company, product, region, _, _ = path.split("/")
    scope = "/".join((company, product, region))
    reason = scope + " / " + version["id"]
    require(region in LANGUAGES and region == version["country_version"]
            and version["language"] == LANGUAGES[region], reason + " locale")
    entry, target = version["official_url"], version["retrieval_url"]
    origin = host(entry)
    host(target)
    normalizer = version["normalizer"]
    require(normalizer in EXTRACTORS, reason + " extractor")
    route = {"host": origin} if entry == target else {"entry": entry, "target": target}
    if normalizer != HTML:
        route["normalizer"] = normalizer
    routes = policy.get(scope)
    require(isinstance(routes, list) and routes.count(route) == 1, reason + " unapproved source route")
    fields = {"rendered_sha256", "rendered_bytes"}
    require(fields.intersection(version) == (fields if normalizer == DOM else set()),
            reason + " extraction mode")
    if normalizer == DOM:
        require(version["rendered_bytes"] > 0 and version["capture_note"].strip()
                and re.fullmatch("[a-f0-9]{64}", version["rendered_sha256"]), reason + " DOM")
    return scope, routes.index(route)


def verify(versions):
    policy = studies.load(studies.HERE / "origins.json")
    used = {check(path, versions[row["version_id"]], policy)
            for path, row in studies.CATALOG.items()}
    for scope, routes in policy.items():
        require(isinstance(routes, list) and routes and
                all((scope, i) in used for i in range(len(routes))), "Unused source route " + scope)
