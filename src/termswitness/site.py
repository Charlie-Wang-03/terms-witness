"""Deterministic bilingual review site built from the validated records."""
import json
import posixpath
import re
from html import escape
from html.parser import HTMLParser
from urllib.parse import urlsplit, urlparse

from .corpus import ROOT, digest, load_versions
from .coverage import calculate
from .validation import records, validate

SITE_URL = "https://charlie-wang-03.github.io/terms-witness/"
REPO_URL = "https://github.com/Charlie-Wang-03/terms-witness"
LOCALES = ("en", "zh-CN")
COPY = json.loads((ROOT / "web/locale.json").read_text(encoding="utf-8"))
CASE_ORDER = {"finding.trial": 0, "finding.activity": 1, "finding.closure": 2}


def h(value):
    return escape(str(value), quote=True)


def safe_url(url):
    parsed = urlparse(url)
    if parsed.scheme not in ("https", "http") or not parsed.netloc:
        raise ValueError("unsafe external URL")
    return h(url)


def t(locale, key):
    return COPY[locale]["ui"][key]


def localized(locale, collection, item, field):
    if locale == "en":
        return item[field]
    return COPY[locale][collection][item["id"]][field]


def source_name(locale, version):
    return COPY[locale]["source_names"][version["agreement_id"]]


def label(locale, value):
    return COPY[locale]["statuses"].get(value, value.replace("_", " "))


def route(locale, name):
    return f"zh-CN/{name}" if locale == "zh-CN" else name


def link(current, target, fragment=None):
    relative = posixpath.relpath(target, posixpath.dirname(current) or ".")
    return h(relative + ("#" + fragment if fragment else ""))


def case_slug(finding):
    slug = finding["id"].rsplit(".", 1)[-1]
    if not re.fullmatch(r"[a-z0-9_-]+", slug):
        raise ValueError("unsafe case slug")
    return slug


def case_path(locale, finding):
    return route(locale, f"cases/{case_slug(finding)}.html")


def source_anchor(version_id):
    return "source-" + version_id


def date_value(locale, value):
    return h(value if value is not None else t(locale, "not_stated"))


def nav_links(locale, path, active):
    items = (
        ("index.html", "nav_home", "home"),
        ("cases.html", "nav_cases", "cases"),
        ("sources.html", "nav_sources", "sources"),
        ("method.html", "nav_method", "method"),
        ("reproduce.html", "nav_reproduce", "reproduce"),
    )
    result = []
    for target, key, section in items:
        current = ' aria-current="page"' if active == section else ""
        result.append(f'<a href="{link(path, route(locale, target))}"{current}>{h(t(locale, key))}</a>')
    return "".join(result)


def page(title, body, locale="en", path="index.html", active="home", description=None):
    other = "zh-CN" if locale == "en" else "en"
    logical = path[6:] if path.startswith("zh-CN/") else path
    counterpart = route(other, logical)
    nav = nav_links(locale, path, active)
    theme = (f'<button class="theme-toggle" type="button" data-theme-toggle '
             f'data-label="{h(t(locale, "theme"))}" data-system="{h(t(locale, "system"))}" '
             f'data-light="{h(t(locale, "light"))}" data-dark="{h(t(locale, "dark"))}">'
             f'{h(t(locale, "theme"))}: {h(t(locale, "system"))}</button>')
    language = (f'<a class="language-switch" href="{link(path, counterpart)}" '
                f'hreflang="{h(other)}">{h(t(locale, "language_switch"))}</a>')
    desc = description or t(locale, "meta_description")
    return (
        '<!doctype html>\n'
        f'<html lang="{h(locale)}"><head><meta charset="utf-8">'
        '<meta name="viewport" content="width=device-width,initial-scale=1">'
        f'<meta name="description" content="{h(desc)}"><meta name="theme-color" content="#f4f7fc">'
        f'<link rel="canonical" href="{safe_url(SITE_URL + path)}">'
        f'<link rel="alternate" hreflang="{h(other)}" href="{safe_url(SITE_URL + counterpart)}">'
        f'<link rel="stylesheet" href="{link(path, "assets/style.css")}">'
        f'<script defer src="{link(path, "assets/app.js")}"></script>'
        f'<title>{h(title)} · TermsWitness</title></head><body>'
        '<div class="reading-progress" data-reading-progress aria-hidden="true"></div>'
        f'<a class="skip-link" href="#content">{h(t(locale, "skip"))}</a>'
        '<header class="site-header"><div class="shell header-inner">'
        f'<a class="brand" href="{link(path, route(locale, "index.html"))}" aria-label="TermsWitness">'
        '<span class="brand-mark" aria-hidden="true"><span></span><span></span><span></span></span>'
        f'<span class="brand-word">TERMS<span>WITNESS</span><small>{h(t(locale, "brand_subtitle"))}</small></span></a>'
        f'<nav class="desktop-nav" aria-label="{h(t(locale, "primary_nav"))}">{nav}{language}{theme}</nav>'
        f'<details class="mobile-nav"><summary>{h(t(locale, "menu"))}</summary>'
        f'<nav aria-label="{h(t(locale, "primary_nav"))}">{nav}{language}{theme}</nav></details>'
        '</div></header>'
        f'<main class="shell" id="content">{body}</main>'
        '<footer class="site-footer"><div class="shell footer-grid">'
        f'<div><strong>TermsWitness</strong><p>{h(t(locale, "footer_mission"))}</p></div>'
        '<nav aria-label="Footer">'
        f'<a href="{link(path, route(locale, "findings.html"))}">{h(t(locale, "nav_findings"))}</a>'
        f'<a href="{link(path, route(locale, "contribute.html"))}">{h(t(locale, "nav_contribute"))}</a>'
        f'<a href="{safe_url(REPO_URL)}">GitHub ↗</a></nav>'
        '</div><div class="shell footer-note">'
        f'{h(t(locale, "footer_boundary"))}</div></footer></body></html>\n'
    )


def intro(locale, eyebrow, title, lead):
    return (f'<section class="page-intro"><p class="eyebrow">{h(t(locale, eyebrow))}</p>'
            f'<h1>{h(t(locale, title))}</h1><p class="lede">{h(t(locale, lead))}</p></section>')


def metric(value, label_text):
    return f'<div><dt>{h(label_text)}</dt><dd>{h(value)}</dd></div>'


def case_card(locale, path, finding, number, versions_by_id):
    source = versions_by_id[finding["agreement_version_ids"][0]]
    detail = case_path(locale, finding)
    return (
        f'<article class="case-row"><div class="row-index">{number:02d}<span class="row-line"></span></div>'
        '<div class="case-row-main"><div class="row-meta">'
        f'<span>{h(source_name(locale, source))}</span>'
        f'<span class="status-badge status-draft">{h(label(locale, finding["status_axes"]["publication"]))}</span></div>'
        f'<h3><a href="{link(path, detail)}">{h(localized(locale, "cases", finding, "title"))}</a></h3>'
        f'<p>{h(localized(locale, "cases", finding, "scenario"))}</p>'
        '<div class="row-links">'
        f'<a href="{link(path, detail)}">{h(t(locale, "read_case"))} →</a>'
        f'<a href="{link(path, route(locale, "sources.html"), source_anchor(source["id"]))}">'
        f'{h(t(locale, "primary_source"))} ↗</a></div></div></article>'
    )


def render_home(locale, path, counts, versions, findings):
    metrics = (
        metric(counts["agreement_versions"], t(locale, "metric_sources"))
        + metric(counts["fragments"]["declared"], t(locale, "metric_fragments"))
        + metric(counts["cases"], t(locale, "metric_cases"))
        + metric(counts["formal_declarations"], t(locale, "metric_proofs"))
    )
    steps = "".join(
        f'<li><span>{number:02d}</span><strong>{h(t(locale, title))}</strong>'
        f'<small>{h(t(locale, detail))}</small></li>'
        for number, title, detail in (
            (1, "trace_source", "trace_source_detail"),
            (2, "trace_interpret", "trace_interpret_detail"),
            (3, "trace_model", "trace_model_detail"),
            (4, "trace_witness", "trace_witness_detail"),
        )
    )
    versions_by_id = {v["id"]: v for v in versions}
    cases = "".join(case_card(locale, path, f, i, versions_by_id) for i, f in enumerate(findings, 1))
    body = (
        '<section class="portal-hero"><div class="hero-copy">'
        f'<p class="eyebrow">{h(t(locale, "home_eyebrow"))}</p>'
        f'<h1>{h(t(locale, "home_title"))}</h1>'
        f'<p class="lede">{h(t(locale, "home_lede"))}</p>'
        '<div class="hero-actions">'
        f'<a class="button button-primary" href="{link(path, route(locale, "cases.html"))}">{h(t(locale, "public_path"))} →</a>'
        f'<a class="button button-outline" href="{link(path, route(locale, "sources.html"))}">{h(t(locale, "research_path"))} →</a></div>'
        '</div><div class="hero-diagram" aria-label="Source to witness path">'
        f'<p class="diagram-caption">{h(t(locale, "trace_heading"))}</p><ol>{steps}</ol></div></section>'
        f'<dl class="metrics">{metrics}</dl>'
        '<section class="path-grid" aria-label="Reading paths">'
        f'<a class="path-card" href="{link(path, route(locale, "cases.html"))}"><span class="path-number">01 / PUBLIC</span>'
        f'<h2>{h(t(locale, "public_title"))}</h2><p>{h(t(locale, "public_desc"))}</p><span class="path-arrow">→</span></a>'
        f'<a class="path-card" href="{link(path, route(locale, "method.html"))}"><span class="path-number">02 / RESEARCH</span>'
        f'<h2>{h(t(locale, "research_title"))}</h2><p>{h(t(locale, "research_desc"))}</p><span class="path-arrow">→</span></a></section>'
        '<section class="editorial-section"><div class="section-head">'
        f'<div><p class="eyebrow">{h(t(locale, "selected_work"))}</p><h2>{h(t(locale, "selected_cases"))}</h2></div>'
        f'<p>{h(t(locale, "selected_cases_note"))}</p></div><div class="case-list">{cases}</div></section>'
        '<aside class="boundary-note"><span class="note-rule"></span>'
        f'<div><strong>{h(t(locale, "boundary_title"))}</strong><p>{h(t(locale, "boundary_text"))}</p></div>'
        f'<a href="{link(path, route(locale, "method.html"))}">{h(t(locale, "read_method"))} →</a></aside>'
    )
    return page(t(locale, "home_title"), body, locale, path, "home")


def source_document(locale, path, version, clauses, sources):
    name = source_name(locale, version)
    fragment_rows = []
    for clause in sorted(clauses, key=lambda x: sources[x["source_reference_id"]]["locator"]["start"]):
        source = sources[clause["source_reference_id"]]
        paraphrase = localized(locale, "clauses", clause, "paraphrase")
        search = " ".join((clause["id"], source["excerpt"], paraphrase))
        case_href = route(locale, f'cases/{clause["case"]}.html')
        fragment_rows.append(
            f'<article class="fragment-row" id="{h(clause["id"])}" data-fragment '
            f'data-search="{h(search.lower())}" data-modeled="{str(clause["modeled"]).lower()}">'
            '<div class="fragment-head">'
            f'<code>{h(clause["id"])}</code>'
            f'<span class="status-badge">{h(t(locale, "modeled") if clause["modeled"] else t(locale, "not_modeled"))}</span></div>'
            f'<blockquote lang="en">“{h(source["excerpt"])}”</blockquote>'
            f'<p class="fragment-interpretation"><strong>{h(t(locale, "candidate_interpretation"))}</strong> '
            f'{h(paraphrase)}</p>'
            '<div class="fragment-footer">'
            f'<span>{h(t(locale, "review_state"))}: {h(label(locale, clause["interpretation_status"]))}</span>'
            f'<a href="{link(path, case_href)}">{h(t(locale, "view_case"))} →</a></div>'
            f'<details class="record-details"><summary>{h(t(locale, "source_location"))}</summary>'
            f'<dl><div><dt>{h(t(locale, "source_offset"))}</dt>'
            f'<dd>{h(source["locator"]["start"])}–{h(source["locator"]["end"])}</dd></div>'
            f'<div><dt>{h(t(locale, "excerpt_hash"))}</dt><dd><code>{h(source["excerpt_sha256"])}</code></dd></div>'
            f'<div><dt>{h(t(locale, "source_version"))}</dt><dd><code>{h(version["id"])}</code></dd></div></dl></details></article>'
        )
    return (
        f'<section class="source-group" id="{h(source_anchor(version["id"]))}" data-source-group>'
        '<div class="source-group-head"><div>'
        f'<p class="eyebrow">{h(version["country_version"])} · {h(version["language"].upper())}</p>'
        f'<h2>{h(name)}</h2><p>{h(t(locale, "document_scope"))}</p></div>'
        f'<a href="{safe_url(version["official_url"])}" rel="noreferrer">{h(t(locale, "official_page"))} ↗</a></div>'
        '<div class="date-grid">'
        f'<div><span>{h(t(locale, "observed"))}</span><strong>{h(version["observed_at"])}</strong></div>'
        f'<div><span>{h(t(locale, "published"))}</span><strong>{date_value(locale, version["published_on"])}</strong></div>'
        f'<div><span>{h(t(locale, "effective"))}</span><strong>{date_value(locale, version["effective_on"])}</strong></div>'
        f'<div><span>{h(t(locale, "updated"))}</span><strong>{date_value(locale, version["last_updated_on"])}</strong></div></div>'
        f'<details class="record-details source-hashes"><summary>{h(t(locale, "show_hashes"))}</summary><dl>'
        f'<div><dt>{h(t(locale, "raw_hash"))}</dt><dd><code>{h(version["raw_sha256"])}</code></dd></div>'
        f'<div><dt>{h(t(locale, "normalized_hash"))}</dt><dd><code>{h(version["normalized_sha256"])}</code></dd></div>'
        '</dl></details>'
        f'<div class="fragment-list">{"".join(fragment_rows)}</div></section>'
    )


def render_sources(locale, path, counts, versions, clauses, sources):
    options = "".join(f'<option value="{h(v["id"])}">{h(source_name(locale, v))}</option>' for v in versions)
    groups = "".join(
        source_document(locale, path, v, [c for c in clauses if c["agreement_version_id"] == v["id"]], sources)
        for v in versions
    )
    body = (
        intro(locale, "sources_eyebrow", "sources_title", "sources_lede")
        + '<div class="source-directory">'
        + "".join(
            f'<a href="{link(path, path, source_anchor(v["id"]))}"><span>{i:02d}</span>'
            f'<strong>{h(source_name(locale, v))}</strong><span>↘</span></a>'
            for i, v in enumerate(versions, 1)
        ) + '</div>'
        + '<section class="filter-panel" data-source-filter><div class="filter-heading">'
        f'<div><p class="eyebrow">{h(t(locale, "browse_records"))}</p>'
        f'<h2>{h(t(locale, "fragment_list_title"))}</h2></div>'
        f'<p role="status" aria-live="polite" data-filter-count>'
        f'{counts["fragments"]["declared"]} {h(t(locale, "fragments_shown"))}</p></div>'
        '<div class="filter-controls"><label>'
        f'{h(t(locale, "search_label"))}<input type="search" data-source-query '
        f'placeholder="{h(t(locale, "search_placeholder"))}"></label><label>'
        f'{h(t(locale, "filter_source"))}<select data-source-agreement>'
        f'<option value="">{h(t(locale, "all_sources"))}</option>{options}</select></label><label>'
        f'{h(t(locale, "filter_model"))}<select data-source-modeled>'
        f'<option value="">{h(t(locale, "all_fragments"))}</option>'
        f'<option value="true">{h(t(locale, "modeled"))}</option>'
        f'<option value="false">{h(t(locale, "not_modeled"))}</option></select></label>'
        f'<button class="button button-outline filter-clear" type="button" data-filter-clear>{h(t(locale, "clear_filters"))}</button>'
        f'</div><p class="filter-hint">{h(t(locale, "search_hint"))}</p></section>'
        f'<div class="source-groups">{groups}</div>'
        f'<p class="empty-state" data-filter-empty hidden>{h(t(locale, "no_matches"))}</p>'
    )
    return page(t(locale, "sources_title"), body, locale, path, "sources")


def render_cases(locale, path, findings, versions):
    by_id = {v["id"]: v for v in versions}
    cards = "".join(case_card(locale, path, f, i, by_id) for i, f in enumerate(findings, 1))
    body = (
        intro(locale, "cases_eyebrow", "cases_title", "cases_lede")
        + '<div class="scope-banner">'
        f'<strong>{h(t(locale, "draft_banner_title"))}</strong><p>{h(t(locale, "draft_banner_body"))}</p></div>'
        f'<div class="case-list case-list-large">{cards}</div>'
        '<div class="reading-path-callout">'
        f'<h2>{h(t(locale, "technical_path_title"))}</h2>'
        f'<p>{h(t(locale, "technical_path_body"))}</p>'
        f'<a href="{link(path, route(locale, "sources.html"))}">{h(t(locale, "browse_sources"))} →</a></div>'
    )
    return page(t(locale, "cases_title"), body, locale, path, "cases")


def toc(locale, path, items):
    links = "".join(f'<a href="{link(path, path, anchor)}" data-toc-link>{h(t(locale, key))}</a>'
                    for anchor, key in items)
    return (f'<details class="reader-toc" open><summary>{h(t(locale, "on_this_page"))}</summary>'
            f'<nav aria-label="{h(t(locale, "on_this_page"))}">{links}</nav></details>')


def render_case_detail(locale, path, finding, versions, interpretations, counterexamples, models):
    version = versions[finding["agreement_version_ids"][0]]
    counterexample = counterexamples[finding["counterexample_id"]]
    model = models[finding["model_id"]]
    title = localized(locale, "cases", finding, "title")
    scenario = localized(locale, "cases", finding, "scenario")
    limitation = localized(locale, "cases", finding, "limitation")
    assumptions = localized(locale, "cases", finding, "assumptions")
    source_links = "".join(
        f'<li><a href="{link(path, route(locale, "sources.html"), ident)}">{h(ident)}</a></li>'
        for ident in finding["clause_ids"]
    )
    interpretation_rows = "".join(
        f'<li><code>{h(ident)}</code><p>{h(localized(locale, "interpretations", interpretations[ident], "summary"))}</p></li>'
        for ident in finding["interpretation_ids"]
    )
    statuses = "".join(
        f'<div><dt>{h(t(locale, "axis_" + axis))}</dt><dd>{h(label(locale, finding["status_axes"][axis]))}</dd></div>'
        for axis in ("proof", "semantic", "legal", "publication")
    )
    proof_rows = "".join(f'<li><code>{h(ident)}</code></li>' for ident in finding["proof_artifact_ids"])
    model_path = model["lean_module"].replace(".", "/") + ".lean"
    model_url = safe_url(REPO_URL + "/blob/main/" + model_path)
    body = (
        '<div class="article-header">'
        f'<a class="back-link" href="{link(path, route(locale, "cases.html"))}">← {h(t(locale, "back_cases"))}</a>'
        f'<p class="eyebrow">{h(t(locale, "case_detail_eyebrow"))} · {h(source_name(locale, version))}</p>'
        f'<h1>{h(title)}</h1>'
        f'<p class="lede">{h(scenario)}</p>'
        f'<div class="article-status"><span class="status-badge status-draft">{h(label(locale, finding["status_axes"]["publication"]))}</span>'
        f'<span>{h(t(locale, "case_disclaimer"))}</span></div></div>'
        '<div class="reader-layout">'
        + toc(locale, path, (("overview", "toc_overview"), ("scope", "toc_scope"),
                              ("trace", "toc_trace"), ("status", "toc_status")))
        + '<article class="article-body">'
        f'<section id="overview"><p class="eyebrow">01 / {h(t(locale, "toc_overview"))}</p>'
        f'<h2>{h(t(locale, "case_observation"))}</h2><p>{h(scenario)}</p>'
        f'<aside class="limit-note"><strong>{h(t(locale, "case_limitation"))}</strong><p>{h(limitation)}</p></aside></section>'
        f'<section id="scope"><p class="eyebrow">02 / {h(t(locale, "toc_scope"))}</p>'
        f'<h2>{h(t(locale, "case_assumptions"))}</h2><ul class="body-list">'
        + "".join(f'<li>{h(item)}</li>' for item in assumptions) + '</ul></section>'
        f'<section id="trace"><p class="eyebrow">03 / {h(t(locale, "toc_trace"))}</p>'
        f'<h2>{h(t(locale, "technical_trace"))}</h2>'
        f'<p>{h(t(locale, "technical_trace_intro"))}</p>'
        f'<details class="technical-details"><summary>{h(t(locale, "open_trace"))}</summary>'
        '<div class="trace-block">'
        f'<h3>{h(t(locale, "case_source"))}</h3>'
        f'<p><a href="{link(path, route(locale, "sources.html"), source_anchor(version["id"]))}">'
        f'{h(source_name(locale, version))}</a></p><ul>{source_links}</ul>'
        f'<h3>{h(t(locale, "case_interpretations"))}</h3><ul class="interpretation-list">{interpretation_rows}</ul>'
        f'<h3>{h(t(locale, "case_model"))}</h3><p><a href="{model_url}"><code>{h(model["id"])}</code> ↗</a></p>'
        f'<h3>{h(t(locale, "case_query"))}</h3><p><code>{h(counterexample["query_id"])}</code> · '
        f'{h(t(locale, "replay"))}: {h(label(locale, counterexample["replay_status"]))}</p>'
        f'<h3>{h(t(locale, "case_witness"))}</h3><p><code>{h(counterexample["lean_witness"])}</code></p>'
        f'<h3>{h(t(locale, "case_proofs"))}</h3><ul>{proof_rows}</ul>'
        f'<h3>{h(t(locale, "case_fingerprint"))}</h3><p><code>{h(finding["dependency_sha256"])}</code></p>'
        '</div></details></section>'
        f'<section id="status"><p class="eyebrow">04 / {h(t(locale, "toc_status"))}</p>'
        f'<h2>{h(t(locale, "status_axes"))}</h2><dl class="status-grid">{statuses}</dl>'
        f'<p class="small-note">{h(t(locale, "status_note"))}</p></section>'
        '</article></div>'
    )
    return page(title, body, locale, path, "cases", scenario)


def render_method(locale, path):
    steps = (
        ("capture", "method_capture_title", "method_capture_body"),
        ("interpret", "method_interpret_title", "method_interpret_body"),
        ("search", "method_search_title", "method_search_body"),
        ("prove", "method_prove_title", "method_prove_body"),
        ("review", "method_review_title", "method_review_body"),
    )
    sections = "".join(
        f'<section id="{anchor}"><p class="eyebrow">{i:02d} / {h(t(locale, "method_step"))}</p>'
        f'<h2>{h(t(locale, title))}</h2><p>{h(t(locale, body))}</p></section>'
        for i, (anchor, title, body) in enumerate(steps, 1)
    )
    body = (
        intro(locale, "method_eyebrow", "method_title", "method_lede")
        + '<div class="reader-layout">'
        + toc(locale, path, tuple((anchor, title) for anchor, title, _ in steps))
        + f'<article class="article-body method-body">{sections}'
        f'<aside class="limit-note"><strong>{h(t(locale, "method_limit_title"))}</strong>'
        f'<p>{h(t(locale, "method_limit_body"))}</p></aside></article></div>'
    )
    return page(t(locale, "method_title"), body, locale, path, "method")


def render_reproduce(locale, path):
    body = (
        intro(locale, "reproduce_eyebrow", "reproduce_title", "reproduce_lede")
        + '<div class="article-body narrow-body"><section>'
        f'<h2>{h(t(locale, "public_gate_title"))}</h2>'
        f'<p>{h(t(locale, "runtime_requirements"))}</p>'
        '<pre><code>uv sync --frozen\npython scripts/clean_gate.py --require-no-private-cache</code></pre>'
        f'<p>{h(t(locale, "public_gate_body"))}</p>'
        f'<p>{h(t(locale, "run_logs"))}: <code>artifacts/runs/</code>.</p></section>'
        '<section>'
        f'<h2>{h(t(locale, "full_gate_title"))}</h2><pre><code>uv run tw corpus verify --mode full</code></pre>'
        f'<p>{h(t(locale, "full_gate_body"))}</p></section>'
        '<section>'
        f'<h2>{h(t(locale, "read_code_title"))}</h2>'
        f'<p><a href="{safe_url(REPO_URL + "/blob/main/scripts/clean_gate.py")}">'
        f'{h(t(locale, "read_code_link"))} ↗</a></p></section></div>'
    )
    return page(t(locale, "reproduce_title"), body, locale, path, "reproduce")


def render_findings(locale, path, findings):
    approved = [f for f in findings if f["status_axes"]["publication"] in ("approved", "published")
                and f["actual_company_defect_claim"]]
    if approved:
        versions = {v["id"]: v for v in load_versions()}
        content = "".join(case_card(locale, path, f, i, versions) for i, f in enumerate(approved, 1))
    else:
        content = (
            '<div class="empty-publication"><span>0</span>'
            f'<h2>{h(t(locale, "no_findings_title"))}</h2><p>{h(t(locale, "no_findings_body"))}</p>'
            f'<a class="button button-outline" href="{link(path, route(locale, "cases.html"))}">'
            f'{h(t(locale, "view_draft_cases"))} →</a></div>'
        )
    body = intro(locale, "findings_eyebrow", "findings_title", "findings_lede") + content
    return page(t(locale, "findings_title"), body, locale, path, "findings")


def render_contribute(locale, path):
    body = (
        intro(locale, "contribute_eyebrow", "contribute_title", "contribute_lede")
        + '<div class="article-body narrow-body"><section>'
        f'<h2>{h(t(locale, "contribute_workflow_title"))}</h2><p>{h(t(locale, "contribute_workflow_body"))}</p>'
        f'<p><a class="button button-outline" href="{safe_url(REPO_URL + "/blob/main/CONTRIBUTING.md")}">'
        f'{h(t(locale, "contribute_guide"))} ↗</a></p></section><section>'
        f'<h2>{h(t(locale, "review_title"))}</h2><p>{h(t(locale, "review_body"))}</p>'
        '</section></div>'
    )
    return page(t(locale, "contribute_title"), body, locale, path, "contribute")


class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.urls = []
        self.ids = set()

    def handle_starttag(self, tag, attrs):
        values = dict(attrs)
        if values.get("id"):
            self.ids.add(values["id"])
        if tag in ("a", "link") and values.get("href"):
            self.urls.append(values["href"])
        if tag == "script" and values.get("src"):
            self.urls.append(values["src"])


def validate_links(result):
    parsed = {}
    for name, content in result.items():
        if name.endswith(".html"):
            parser = Links()
            parser.feed(content)
            parsed[name] = parser
    for name, parser in parsed.items():
        for url in parser.urls:
            parts = urlsplit(url)
            if parts.scheme:
                safe_url(url)
                continue
            if url.startswith("//"):
                raise ValueError("unsafe protocol-relative link in " + name)
            target = posixpath.normpath(posixpath.join(posixpath.dirname(name), parts.path)) if parts.path else name
            if target not in result:
                raise ValueError("broken site link in " + name + ": " + url)
            if parts.fragment and (target not in parsed or parts.fragment not in parsed[target].ids):
                raise ValueError("broken site anchor in " + name + ": " + url)


def validate_translations(clauses, findings, interpretations, versions):
    zh = COPY["zh-CN"]
    if set(COPY["en"]["ui"]) != set(zh["ui"]):
        raise ValueError("English and Chinese interface keys differ")
    for collection, items, fields in (
        ("clauses", clauses, ("paraphrase",)),
        ("cases", findings, ("title", "scenario", "limitation", "assumptions")),
        ("interpretations", interpretations, ("summary",)),
    ):
        expected = {item["id"] for item in items}
        if set(zh[collection]) != expected:
            raise ValueError("Chinese presentation records differ: " + collection)
        for item in items:
            translated = zh[collection][item["id"]]
            for field in fields:
                if not translated[field]:
                    raise ValueError("missing Chinese presentation text: " + item["id"] + "." + field)
            if "assumptions" in fields and len(translated["assumptions"]) != len(item["assumptions"]):
                raise ValueError("translated assumption count mismatch: " + item["id"])
    for locale in LOCALES:
        for version in versions:
            if version["agreement_id"] not in COPY[locale]["source_names"]:
                raise ValueError("missing source display name: " + version["agreement_id"])


def outputs():
    validate()
    counts = calculate()
    versions = load_versions()
    clauses = records("clauses")
    sources = {s["id"]: s for s in records("sources")}
    findings = sorted(records("findings"), key=lambda f: CASE_ORDER.get(f["id"], 99))
    interpretations = {item["id"]: item for item in records("interpretations")}
    counterexamples = {item["id"]: item for item in records("counterexamples")}
    models = {item["id"]: item for item in json.loads((ROOT / "models/registry.json").read_text(encoding="utf-8"))["models"]}
    validate_translations(clauses, findings, list(interpretations.values()), versions)
    result = {
        "assets/style.css": (ROOT / "web/style.css").read_text(encoding="utf-8"),
        "assets/app.js": (ROOT / "web/app.js").read_text(encoding="utf-8"),
    }
    by_version = {item["id"]: item for item in versions}
    for locale in LOCALES:
        for name, render in (
            ("index.html", lambda path: render_home(locale, path, counts, versions, findings)),
            ("sources.html", lambda path: render_sources(locale, path, counts, versions, clauses, sources)),
            ("cases.html", lambda path: render_cases(locale, path, findings, versions)),
            ("findings.html", lambda path: render_findings(locale, path, findings)),
            ("method.html", lambda path: render_method(locale, path)),
            ("reproduce.html", lambda path: render_reproduce(locale, path)),
            ("contribute.html", lambda path: render_contribute(locale, path)),
        ):
            path = route(locale, name)
            result[path] = render(path)
        for finding in findings:
            path = case_path(locale, finding)
            result[path] = render_case_detail(locale, path, finding, by_version,
                                              interpretations, counterexamples, models)
    validate_links(result)
    return result


def build(check=False):
    rendered = outputs()
    directory = ROOT / "site"
    for name, content in rendered.items():
        path = directory / name
        if check:
            if not path.exists() or path.read_text(encoding="utf-8") != content:
                raise ValueError("site baseline missing or differs: " + name)
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content, encoding="utf-8", newline="\n")
    return {"status": "passed", "check": check,
            "files": {name: digest(value.encode("utf-8")) for name, value in rendered.items()}}
