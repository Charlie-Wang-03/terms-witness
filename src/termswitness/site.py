"""Deterministic bilingual review site built from the validated records."""
import json
import posixpath
import re
from html import escape
from html.parser import HTMLParser
from urllib.parse import urlsplit, urlparse

from . import china
from .corpus import ROOT, digest, load_versions
from .coverage import calculate
from .validation import records, validate

SITE_URL = "https://charlie-wang-03.github.io/terms-witness/"
REPO_URL = "https://github.com/Charlie-Wang-03/terms-witness"
LOCALES = ("en", "zh-CN")
COPY = json.loads((ROOT / "web/locale.json").read_text(encoding="utf-8"))
EDITORIAL = json.loads((ROOT / "web/editorial.json").read_text(encoding="utf-8"))
CHINA = json.loads((ROOT / "web/china_research.json").read_text(encoding="utf-8"))
CHINA_EVIDENCE = china.load()
CHINA_CASES = {case["id"]: case for case in CHINA_EVIDENCE["cases"]}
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


def reader(locale, finding, field):
    return EDITORIAL[locale]["cases"][finding["id"]][field]


def source_name(locale, version):
    return COPY[locale]["source_names"][version.get("agreement_id") or version["service"]]


def label(locale, value):
    return COPY[locale]["statuses"].get(value, value.replace("_", " "))


def route(locale, name):
    return f"zh-CN/{name}" if locale == "zh-CN" else name


def link(current, target, fragment=None):
    relative = posixpath.relpath(target, posixpath.dirname(current) or ".")
    return h(relative + ("#" + fragment if fragment else ""))


def case_slug(finding):
    slug = finding["id"].removeprefix("finding.").replace(".", "-")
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
        ("guide.html", "nav_guide", "guide"),
        ("sources.html", "nav_sources", "sources"),
        ("method.html", "nav_method", "method"),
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
        f'<nav aria-label="{h(t(locale, "footer_nav"))}">'
        f'<a href="{link(path, route(locale, "reproduce.html"))}">{h(t(locale, "nav_reproduce"))}</a>'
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
        f'<h3><a href="{link(path, detail)}">{h(reader(locale, finding, "reader_title"))}</a></h3>'
        f'<p>{h(reader(locale, finding, "card_summary"))}</p>'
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
    cases = all_case_cards(locale, path, findings, versions_by_id)
    body = (
        '<section class="portal-hero"><div class="hero-copy">'
        f'<p class="eyebrow">{h(t(locale, "home_eyebrow"))}</p>'
        f'<h1>{h(t(locale, "home_title"))}</h1>'
        f'<p class="lede">{h(t(locale, "home_lede"))}</p>'
        '<div class="hero-actions">'
        f'<a class="button button-primary" href="{link(path, route(locale, "cases.html"))}">{h(t(locale, "public_path"))} →</a>'
        f'<a class="button button-outline" href="{link(path, route(locale, "sources.html"))}">{h(t(locale, "research_path"))} →</a></div>'
        f'<a class="guide-link" href="{link(path, route(locale, "guide.html"))}">'
        f'{h(t(locale, "guide_home_link"))} →</a>'
        f'</div><div class="hero-diagram" aria-label="{h(t(locale, "trace_heading"))}">'
        f'<p class="diagram-caption">{h(t(locale, "trace_heading"))}</p><ol>{steps}</ol></div></section>'
        f'<dl class="metrics">{metrics}</dl>'
        f'<section class="path-grid" aria-label="{h(t(locale, "reading_paths"))}">'
        f'<a class="path-card" href="{link(path, route(locale, "cases.html"))}"><span class="path-number">01 / {h(t(locale, "public_label"))}</span>'
        f'<h2>{h(t(locale, "public_title"))}</h2><p>{h(t(locale, "public_desc"))}</p><span class="path-arrow">→</span></a>'
        f'<a class="path-card" href="{link(path, route(locale, "method.html"))}"><span class="path-number">02 / {h(t(locale, "research_label"))}</span>'
        f'<h2>{h(t(locale, "research_title"))}</h2><p>{h(t(locale, "research_desc"))}</p><span class="path-arrow">→</span></a></section>'
        '<section class="editorial-section"><div class="section-head">'
        f'<div><p class="eyebrow">{h(t(locale, "selected_work"))}</p><h2>{h(t(locale, "selected_cases"))}</h2></div>'
        f'<p>{h(t(locale, "selected_cases_note"))}</p></div><div class="case-list">{cases}</div></section>'
        '<aside class="boundary-note"><span class="note-rule"></span>'
        f'<div><strong>{h(t(locale, "boundary_title"))}</strong><p>{h(t(locale, "boundary_text"))}</p></div>'
        f'<a href="{link(path, route(locale, "method.html"))}">{h(t(locale, "read_method"))} →</a></aside>'
    )
    return page(t(locale, "home_title"), body, locale, path, "home")


def source_document(locale, path, version, clauses, sources, findings):
    name = source_name(locale, version)
    fragment_rows = []
    for passage in CHINA_EVIDENCE["passages"]:
        if passage["source_version_id"] != version["id"]:
            continue
        related = [key for key, case in CHINA_CASES.items() if passage["id"] in case["passage_ids"]]
        links = " ".join(f'<a href="{link(path, china_path(locale, key))}">'
                         f'{h(CHINA[locale]["cases"][key]["title"])} →</a>' for key in related)
        search = " ".join([name, passage["id"], passage["clause"], passage["excerpt"]]
                          + [CHINA[locale]["cases"][key]["title"] for key in related])
        fragment_rows.append(
            f'<article class="fragment-row" id="{h(passage["id"])}" data-fragment '
            f'data-search="{h(search.lower())}" data-modeled="research">'
            f'<div class="fragment-head"><strong>{h(passage["clause"])}</strong>'
            f'<span class="status-badge">{h(t(locale, "research_excerpt"))}</span></div>'
            f'<blockquote lang="zh-CN">“{h(passage["excerpt"])}”</blockquote>'
            f'<div class="fragment-footer"><span>{h(t(locale, "review_state"))}: '
            f'{h(label(locale, "unreviewed"))}</span>{links}</div>'
            f'<details class="record-details"><summary>{h(t(locale, "source_location"))}</summary>'
            f'<dl><div><dt>{h(t(locale, "source_offset"))}</dt>'
            f'<dd>{h(passage["start"])}–{h(passage["end"])}</dd></div>'
            f'<div><dt>{h(t(locale, "excerpt_hash"))}</dt><dd><code>{h(passage["excerpt_sha256"])}</code></dd></div>'
            f'<div><dt>{h(t(locale, "source_version"))}</dt><dd><code>{h(version["id"])}</code></dd></div></dl></details></article>'
        )
    for clause in sorted(clauses, key=lambda x: sources[x["source_reference_id"]]["locator"]["start"]):
        source = sources[clause["source_reference_id"]]
        paraphrase = localized(locale, "clauses", clause, "paraphrase")
        search = " ".join((name, clause["id"], source["excerpt"], paraphrase))
        links = " ".join(f'<a href="{link(path, case_path(locale, f))}">'
                         f'{h(reader(locale, f, "reader_title"))} →</a>'
                         for f in findings if clause["id"] in f["clause_ids"])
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
            f'{links}</div>'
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


def render_sources(locale, path, counts, versions, clauses, sources, findings):
    versions = versions + CHINA_EVIDENCE["source_versions"]
    options = "".join(f'<option value="{h(v["id"])}">{h(source_name(locale, v))}</option>' for v in versions)
    groups = "".join(
        source_document(locale, path, v, [c for c in clauses if c["agreement_version_id"] == v["id"]], sources, findings)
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
        f'<option value="research">{h(t(locale, "research_excerpt"))}</option>'
        f'<option value="false">{h(t(locale, "not_modeled"))}</option></select></label>'
        f'<button class="button button-outline filter-clear" type="button" data-filter-clear>{h(t(locale, "clear_filters"))}</button>'
        f'</div><p class="filter-hint">{h(t(locale, "search_hint"))}</p></section>'
        f'<div class="source-groups">{groups}</div>'
        f'<p class="empty-state" data-filter-empty hidden>{h(t(locale, "no_matches"))}</p>'
    )
    return page(t(locale, "sources_title"), body, locale, path, "sources")


def render_cases(locale, path, findings, versions):
    by_id = {v["id"]: v for v in versions}
    cards = all_case_cards(locale, path, findings, by_id)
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


def walkthrough(locale, finding):
    steps = EDITORIAL[locale]["cases"][finding["id"]]["walkthrough"]
    return '<ol class="walkthrough">' + "".join(
        f'<li><span class="step-number">{number:02d}</span><div><h3>{h(step["title"])}</h3>'
        f'<p>{h(step["body"])}</p></div></li>'
        for number, step in enumerate(steps, 1)
    ) + '</ol>'


def comparison(locale, finding):
    data = EDITORIAL[locale]["cases"][finding["id"]]["comparison"]
    if data["display"] == "timeline":
        rows = "".join(
            f'<li class="{"boundary-row" if index == data.get("highlight_row") else ""}"><span class="timeline-point">{index + 1:02d}</span>'
            f'<div><h3>{h(row[0])}</h3><div class="visual-results">'
            + "".join(f'<span><small>{h(data["headers"][col])}</small><strong>{h(row[col])}</strong></span>'
                      for col in range(1, len(row))) + '</div></div></li>'
            for index, row in enumerate(data["rows"])
        )
        visual = (f'<figure class="boundary-figure"><ol class="boundary-timeline">{rows}</ol>'
                  f'<figcaption>{h(data["caption"])}</figcaption></figure>')
    elif data["display"] == "branch":
        rows = "".join(
            f'<li class="{"boundary-row" if index == data.get("highlight_row") else ""}"><h3>{h(row[0])}</h3>'
            f'<div class="visual-results">'
            + "".join(f'<span><small>{h(data["headers"][col])}</small><strong>{h(row[col])}</strong></span>'
                      for col in range(1, len(row))) + '</div></li>'
            for index, row in enumerate(data["rows"])
        )
        visual = (f'<figure class="boundary-figure branch-figure"><p class="branch-rule">'
                  f'{h(data["visual_intro"])}</p><ol class="branch-list">{rows}</ol>'
                  f'<figcaption>{h(data["caption"])}</figcaption></figure>')
    else:
        headers = "".join(f'<th scope="col">{h(value)}</th>' for value in data["headers"])
        rows = "".join(
            f'<tr class="{"boundary-row" if index == data.get("highlight_row") else ""}">'
            + "".join(f'<th scope="row">{h(value)}</th>' if col == 0 else f'<td>{h(value)}</td>'
                      for col, value in enumerate(row)) + '</tr>'
            for index, row in enumerate(data["rows"])
        )
        visual = (f'<div class="comparison-scroll"><table class="comparison-table">'
                  f'<caption>{h(data["caption"])}</caption><thead><tr>{headers}</tr></thead>'
                  f'<tbody>{rows}</tbody></table></div>'
                  f'<p class="table-scroll-hint">{h(t(locale, "table_scroll_hint"))}</p>')
    return visual + f'<p class="comparison-reading">{h(data["reading"])}</p>'


def evidence_chain(locale, path, finding, version, clauses, sources, interpretations, model, counterexample):
    display = EDITORIAL[locale]["cases"][finding["id"]]
    clause = clauses[display["lead_clause_id"]]
    source = sources[clause["source_reference_id"]]
    interpretation_rows = "".join(
        f'<li>{h(localized(locale, "interpretations", interpretations[ident], "summary"))}</li>'
        for ident in finding["interpretation_ids"]
    )
    model_url = safe_url(REPO_URL + "/blob/main/" + model["lean_module"].replace(".", "/") + ".lean")
    assignments = "".join(
        f'<div><dt><code>{h(name)}</code></dt><dd><code>{h(json.dumps(value))}</code></dd></div>'
        for name, value in counterexample["assignments"].items()
    )
    return (
        '<ol class="evidence-chain">'
        f'<li><span class="chain-number">01</span><div><h3>{h(t(locale, "chain_source"))}</h3>'
        f'<blockquote lang="en">“{h(source["excerpt"])}”</blockquote>'
        f'<p>{h(source_name(locale, version))} · {h(t(locale, "observed"))}: '
        f'{h(version["observed_at"])}</p>'
        f'<a href="{link(path, route(locale, "sources.html"), clause["id"])}">'
        f'{h(t(locale, "chain_open_source"))} →</a></div></li>'
        f'<li><span class="chain-number">02</span><div><h3>{h(t(locale, "chain_interpretation"))}</h3>'
        f'<ul>{interpretation_rows}</ul><p class="chain-note">{h(t(locale, "chain_review_note"))}</p></div></li>'
        f'<li><span class="chain-number">03</span><div><h3>{h(t(locale, "chain_model"))}</h3>'
        f'<p>{h(display["model_reading"])}</p><a href="{model_url}">{h(t(locale, "chain_open_model"))} '
        f'<code>{h(model["id"])}</code> ↗</a></div></li>'
        f'<li><span class="chain-number">04</span><div><h3>{h(t(locale, "chain_witness"))}</h3>'
        f'<p>{h(display["witness_reading"])}</p>'
        f'<dl class="witness-values">{assignments}</dl>'
        f'<p class="chain-note">{h(t(locale, "chain_replay"))}: '
        f'{h(label(locale, counterexample["replay_status"]))} · '
        f'<code>{h(counterexample["lean_witness"])}</code></p></div></li>'
        '</ol>'
    )


def render_case_detail(locale, path, finding, versions, clauses, sources,
                       interpretations, counterexamples, models):
    version = versions[finding["agreement_version_ids"][0]]
    counterexample = counterexamples[finding["counterexample_id"]]
    model = models[finding["model_id"]]
    title = reader(locale, finding, "reader_title")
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
    sections = [("overview", "toc_overview")]
    compare = ""
    if "comparison" in EDITORIAL[locale]["cases"][finding["id"]]:
        sections.append(("comparison", "toc_comparison"))
        compare = (f'<section id="comparison"><p class="eyebrow">{h(t(locale, "toc_comparison"))}</p>'
                   f'<h2>{h(t(locale, "comparison_title"))}</h2>{comparison(locale, finding)}</section>')
    sections.extend([("scope", "toc_scope"), ("trace", "toc_trace"), ("status", "toc_status")])
    model_path = model["lean_module"].replace(".", "/") + ".lean"
    model_url = safe_url(REPO_URL + "/blob/main/" + model_path)
    body = (
        '<div class="article-header">'
        f'<a class="back-link" href="{link(path, route(locale, "cases.html"))}">← {h(t(locale, "back_cases"))}</a>'
        f'<p class="eyebrow">{h(t(locale, "case_detail_eyebrow"))} · {h(source_name(locale, version))}</p>'
        f'<h1>{h(title)}</h1>'
        f'<p class="lede">{h(reader(locale, finding, "hook"))}</p>'
        f'<div class="article-status"><span class="status-badge status-draft">{h(label(locale, finding["status_axes"]["publication"]))}</span>'
        f'<span>{h(t(locale, "case_disclaimer"))}</span></div></div>'
        '<div class="reader-layout">'
        + toc(locale, path, sections)
        + '<article class="article-body">'
        f'<section id="overview"><p class="eyebrow">{h(t(locale, "toc_overview"))}</p>'
        f'<h2>{h(t(locale, "walkthrough_title"))}</h2>{walkthrough(locale, finding)}'
        f'<div class="registered-observation"><p class="eyebrow">{h(t(locale, "registered_observation"))}</p>'
        f'<p>{h(scenario)}</p></div></section>'
        + compare
        + f'<section id="scope"><p class="eyebrow">{h(t(locale, "toc_scope"))}</p>'
        f'<h2>{h(t(locale, "case_assumptions"))}</h2><ul class="body-list">'
        + "".join(f'<li>{h(item)}</li>' for item in assumptions)
        + f'</ul><aside class="limit-note"><strong>{h(t(locale, "case_limitation"))}</strong>'
          f'<p>{h(limitation)}</p></aside></section>'
        f'<section id="trace"><p class="eyebrow">{h(t(locale, "toc_trace"))}</p>'
        f'<h2>{h(t(locale, "technical_trace"))}</h2>'
        f'<p>{h(t(locale, "technical_trace_intro"))}</p>'
        + evidence_chain(locale, path, finding, version, clauses, sources,
                         interpretations, model, counterexample)
        + f'<details class="technical-details"><summary>{h(t(locale, "open_trace"))}</summary>'
        '<div class="trace-block">'
        f'<h3>{h(t(locale, "record_title"))}</h3>'
        f'<p>{h(localized(locale, "cases", finding, "title"))}</p>'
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
        f'<section id="status"><p class="eyebrow">{h(t(locale, "toc_status"))}</p>'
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
        + f'<p class="guide-invite">{h(t(locale, "guide_invite"))} '
          f'<a href="{link(path, route(locale, "guide.html"))}">{h(t(locale, "nav_guide"))} →</a></p>'
        + '<div class="reader-layout">'
        + toc(locale, path, tuple((anchor, title) for anchor, title, _ in steps))
        + f'<article class="article-body method-body">{sections}'
        f'<aside class="limit-note"><strong>{h(t(locale, "method_limit_title"))}</strong>'
        f'<p>{h(t(locale, "method_limit_body"))}</p></aside></article></div>'
    )
    return page(t(locale, "method_title"), body, locale, path, "method")


def render_guide(locale, path, findings):
    data = EDITORIAL[locale]["guide"]
    trial = next(finding for finding in findings if finding["id"] == "finding.trial")
    source = link(path, route(locale, "sources.html"),
                  EDITORIAL[locale]["cases"][trial["id"]]["lead_clause_id"])
    case = link(path, case_path(locale, trial))
    start = "".join(f'<p>{h(value)}</p>' for value in data["start_paragraphs"])
    steps = "".join(
        f'<li><span class="step-number">{number:02d}</span><div><h3>{h(step["title"])}</h3>'
        f'<p>{h(step["body"])}</p></div></li>'
        for number, step in enumerate(data["worked_steps"], 1)
    )
    glossary = "".join(
        f'<div><dt>{h(item["term"])}</dt><dd>{h(item["meaning"])}</dd></div>'
        for item in data["glossary"]
    )
    limits = "".join(f'<p>{h(value)}</p>' for value in data["limits_paragraphs"])
    body = (
        f'<section class="page-intro"><p class="eyebrow">{h(data["eyebrow"])}</p>'
        f'<h1>{h(data["title"])}</h1><p class="lede">{h(data["lede"])}</p></section>'
        '<div class="reader-layout">'
        + toc(locale, path, (("start", "guide_toc_start"), ("worked", "guide_toc_worked"),
                              ("glossary", "guide_toc_glossary"), ("limits", "guide_toc_limits"),
                              ("next", "guide_toc_next")))
        + '<article class="article-body guide-body">'
        f'<section id="start"><p class="eyebrow">01 / {h(t(locale, "guide_toc_start"))}</p>'
        f'<h2>{h(data["start_title"])}</h2>{start}</section>'
        f'<section id="worked"><p class="eyebrow">02 / {h(t(locale, "guide_toc_worked"))}</p>'
        f'<h2>{h(data["worked_title"])}</h2><p>{h(data["worked_intro"])}</p>'
        f'<ol class="walkthrough">{steps}</ol>'
        '<div class="guide-source-links">'
        f'<a href="{source}">{h(t(locale, "guide_source_link"))} →</a>'
        f'<a href="{case}">{h(t(locale, "guide_case_link"))} →</a></div></section>'
        f'<section id="glossary"><p class="eyebrow">03 / {h(t(locale, "guide_toc_glossary"))}</p>'
        f'<h2>{h(data["glossary_title"])}</h2><dl class="glossary-grid">{glossary}</dl></section>'
        f'<section id="limits"><p class="eyebrow">04 / {h(t(locale, "guide_toc_limits"))}</p>'
        f'<h2>{h(data["limits_title"])}</h2>{limits}</section>'
        f'<section id="next"><p class="eyebrow">05 / {h(t(locale, "guide_toc_next"))}</p>'
        f'<h2>{h(data["next_title"])}</h2><p>{h(data["next_body"])}</p>'
        f'<a class="button button-primary" href="{case}">{h(t(locale, "guide_case_link"))} →</a>'
        '</section></article></div>'
    )
    return page(data["title"], body, locale, path, "guide", data["lede"])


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
    count = len(findings) + len(CHINA_CASES)
    approved = [f for f in findings if f["status_axes"]["publication"] in ("approved", "published")
                and f["actual_company_defect_claim"]]
    if approved:
        versions = {v["id"]: v for v in load_versions()}
        content = "".join(case_card(locale, path, f, i, versions) for i, f in enumerate(approved, 1))
    else:
        content = (
            '<div class="empty-publication"><span>0</span>'
            f'<h2>{h(t(locale, "no_findings_title"))}</h2><p>{h(t(locale, "no_findings_body").format(count=count))}</p>'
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


def china_path(locale, service):
    return route(locale, f"china/{service}.html")


def china_versions():
    versions = {v["id"]: v for v in CHINA_EVIDENCE["source_versions"]}
    return {key: versions[case["source_version_id"]] for key, case in CHINA_CASES.items()}


def china_case_card(locale, path, service, index):
    ui = CHINA[locale]["ui"]
    copy = CHINA[locale]["cases"][service]
    version = china_versions()[service]
    return (
        f'<article class="case-row"><div class="row-index">{index:02d}<span class="row-line"></span></div>'
        f'<div class="case-row-main"><div class="row-meta"><span>{h(copy["service_label"])}</span>'
        f'<span class="status-badge status-draft">{h(ui["draft_label"])}</span></div>'
        f'<h3><a href="{link(path, china_path(locale, service))}">{h(copy["title"])}</a></h3>'
        f'<p>{h(copy["summary"])}</p><div class="row-links">'
        f'<a href="{link(path, china_path(locale, service))}">{h(t(locale, "read_case"))} →</a>'
        f'<a href="{link(path, route(locale, "sources.html"), source_anchor(version["id"]))}">{h(t(locale, "primary_source"))} ↗</a>'
        '</div></div></article>'
    )


def all_case_cards(locale, path, findings, versions_by_id):
    original = "".join(case_card(locale, path, finding, index, versions_by_id)
                       for index, finding in enumerate(findings, 1))
    research = "".join(china_case_card(locale, path, service, index)
                       for index, service in enumerate(CHINA_CASES, len(findings) + 1))
    return original + research


def render_china_index(locale, path):
    ui = CHINA[locale]["ui"]
    cards = "".join(china_case_card(locale, path, service, index)
                    for index, service in enumerate(CHINA_CASES, 1))
    body = (
        f'<section class="page-intro"><p class="eyebrow">{h(ui["eyebrow"])}</p>'
        f'<h1>{h(ui["title"])}</h1><p class="lede">{h(ui["lead"])}</p></section>'
        f'<div class="scope-banner"><strong>{h(ui["draft_title"])}</strong>'
        f'<p>{h(ui["draft_body"])}</p></div>'
        f'<div class="case-list case-list-large">{cards}</div>'
    )
    return page(ui["title"], body, locale, path, "cases")


def render_china_detail(locale, path, service):
    ui = CHINA[locale]["ui"]
    copy = CHINA[locale]["cases"][service]
    version = china_versions()[service]
    passages = [p for p in CHINA_EVIDENCE["passages"]
                if p["id"] in CHINA_CASES[service]["passage_ids"]]
    excerpts = "".join(
        f'<li><strong>{h(p["clause"])}</strong> <blockquote lang="zh-CN">'
        f'{h(p["excerpt"])}</blockquote></li>' for p in passages
    )
    dates = "".join(
        f'<div><dt>{h(ui[label])}</dt><dd>{h(version[field] or ui["not_stated"])}</dd></div>'
        for label, field in (("observed", "observed_at"), ("effective", "effective_on"),
                             ("updated", "last_updated_on"))
    )
    module = CHINA_CASES[service]["lean_module"]
    model_url = REPO_URL + "/blob/main/research/china-platforms/" + module + ".lean"
    check_url = REPO_URL + "/blob/main/research/china-platforms/check.py"
    body = (
        f'<section class="page-intro"><p class="eyebrow">{h(copy["service_label"])}</p>'
        f'<h1>{h(copy["title"])}</h1><p class="lede">{h(copy["question"])}</p></section>'
        f'<div class="scope-banner"><strong>{h(ui["draft_title"])}</strong>'
        f'<p>{h(ui["draft_body"])}</p></div>'
        '<div class="article-body narrow-body">'
        f'<section><h2>{h(ui["source_title"])}</h2>'
        f'<p><a href="{safe_url(version["official_url"])}">{h(ui["source_link"])} ↗</a></p>'
        f'<dl class="witness-values">{dates}</dl>'
        f'<h3>{h(ui["excerpts_title"])}</h3><p>{h(ui["excerpts_note"])}</p>'
        f'<ul>{excerpts}</ul></section>'
        f'<section><h2>{h(ui["model_title"])}</h2><p>{h(copy["model"])}</p>'
        f'<p><a href="{safe_url(model_url)}">{h(ui["model_link"])} ↗</a> · '
        f'<a href="{safe_url(check_url)}">{h(ui["method_link"])} ↗</a></p></section>'
        f'<section><h2>{h(ui["open_title"])}</h2><p>{h(copy["open"])}</p>'
        f'<p><a href="{link(path, route(locale, "cases.html"))}">'
        f'{h(ui["back_link"])} →</a></p></section></div>'
    )
    return page(copy["title"], body, locale, path, "cases")


class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.urls = []
        self.ids = set()

    def handle_starttag(self, tag, attrs):
        values = dict(attrs)
        if values.get("id"):
            if values["id"] in self.ids:
                raise ValueError("duplicate page anchor: " + values["id"])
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


def validate_comparison(data, ident):
    if data["display"] not in ("timeline", "branch", "table"):
        raise ValueError("unknown comparison layout: " + ident)
    headers, rows = data["headers"], data["rows"]
    if (len(headers) < 2 or not all(headers) or not rows or not data["caption"] or not data["reading"]
            or (data["display"] == "branch" and not data.get("visual_intro"))
            or any(len(row) != len(headers) or not all(row) for row in rows)):
        raise ValueError("incomplete reader comparison: " + ident)
    if "highlight_row" in data and (type(data["highlight_row"]) is not int or data["highlight_row"] not in range(len(rows))):
        raise ValueError("unknown comparison row: " + ident)


def validate_presentation(clauses, findings, interpretations, versions):
    zh = COPY["zh-CN"]
    if set(COPY["en"]["ui"]) != set(zh["ui"]):
        raise ValueError("English and Chinese interface keys differ")
    if set(EDITORIAL) != set(LOCALES):
        raise ValueError("reader languages differ")
    if set(EDITORIAL["en"]["guide"]) != set(EDITORIAL["zh-CN"]["guide"]):
        raise ValueError("reader guide fields differ")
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
        if set(EDITORIAL[locale]["cases"]) != {item["id"] for item in findings}:
            raise ValueError("reader case records differ: " + locale)
        for finding in findings:
            entry = EDITORIAL[locale]["cases"][finding["id"]]
            for key in ("reader_title", "card_summary", "hook", "model_reading", "witness_reading"):
                if not entry.get(key):
                    raise ValueError("missing reader text: " + locale + "." + finding["id"] + "." + key)
            if entry["lead_clause_id"] not in finding["clause_ids"]:
                raise ValueError("reader source is outside case: " + finding["id"])
            if "comparison" in entry:
                validate_comparison(entry["comparison"], finding["id"])
            if not entry["walkthrough"] or any(not step["title"] or not step["body"]
                                               for step in entry["walkthrough"]):
                raise ValueError("incomplete case walkthrough: " + finding["id"])
        guide = EDITORIAL[locale]["guide"]
        if not guide["worked_steps"] or not guide["glossary"]:
            raise ValueError("incomplete reader guide: " + locale)
        if (not guide["start_paragraphs"] or not guide["limits_paragraphs"]
                or any(not paragraph for paragraph in guide["start_paragraphs"] + guide["limits_paragraphs"])):
            raise ValueError("incomplete guide explanation: " + locale)
        if any(not step["title"] or not step["body"] for step in guide["worked_steps"]):
            raise ValueError("incomplete worked example: " + locale)
        if any(not item["term"] or not item["meaning"] for item in guide["glossary"]):
            raise ValueError("incomplete glossary: " + locale)
        for version in versions + CHINA_EVIDENCE["source_versions"]:
            if not source_name(locale, version):
                raise ValueError("missing source display name: " + version["id"])
    for finding in findings:
        english = EDITORIAL["en"]["cases"][finding["id"]]
        chinese = EDITORIAL["zh-CN"]["cases"][finding["id"]]
        if (english["lead_clause_id"] != chinese["lead_clause_id"]
                or ("comparison" in english) != ("comparison" in chinese)):
            raise ValueError("reader case structure differs by language: " + finding["id"])

    if set(CHINA) != set(LOCALES):
        raise ValueError("China research languages differ")
    if set(CHINA["en"]["ui"]) != set(CHINA["zh-CN"]["ui"]):
        raise ValueError("China research interface keys differ")
    for locale in LOCALES:
        if set(CHINA[locale]["cases"]) != set(CHINA_CASES):
            raise ValueError("China research case coverage differs: " + locale)
        if not all(CHINA[locale]["ui"].values()):
            raise ValueError("China research interface text missing: " + locale)
        for service in CHINA_CASES:
            if not all(CHINA[locale]["cases"][service].values()):
                raise ValueError("China research case text missing: " + service)


def outputs():
    validate()
    counts = calculate(CHINA_EVIDENCE)
    versions = load_versions()
    clauses = records("clauses")
    sources = {s["id"]: s for s in records("sources")}
    findings = sorted(records("findings"), key=lambda f: CASE_ORDER.get(f["id"], 99))
    interpretations = {item["id"]: item for item in records("interpretations")}
    counterexamples = {item["id"]: item for item in records("counterexamples")}
    models = {item["id"]: item for item in json.loads((ROOT / "models/registry.json").read_text(encoding="utf-8"))["models"]}
    validate_presentation(clauses, findings, list(interpretations.values()), versions)
    result = {
        "assets/style.css": (ROOT / "web/style.css").read_text(encoding="utf-8"),
        "assets/app.js": (ROOT / "web/app.js").read_text(encoding="utf-8"),
    }
    by_version = {item["id"]: item for item in versions}
    by_clause = {item["id"]: item for item in clauses}
    for locale in LOCALES:
        for name, render in (
            ("index.html", lambda path: render_home(locale, path, counts, versions, findings)),
            ("sources.html", lambda path: render_sources(locale, path, counts, versions, clauses, sources, findings)),
            ("cases.html", lambda path: render_cases(locale, path, findings, versions)),
            ("china-platforms.html", lambda path: render_china_index(locale, path)),
            ("guide.html", lambda path: render_guide(locale, path, findings)),
            ("findings.html", lambda path: render_findings(locale, path, findings)),
            ("method.html", lambda path: render_method(locale, path)),
            ("reproduce.html", lambda path: render_reproduce(locale, path)),
            ("contribute.html", lambda path: render_contribute(locale, path)),
        ):
            path = route(locale, name)
            result[path] = render(path)
        for finding in findings:
            path = case_path(locale, finding)
            if path in result:
                raise ValueError("duplicate case URL: " + path)
            result[path] = render_case_detail(locale, path, finding, by_version, by_clause, sources,
                                              interpretations, counterexamples, models)
        for service in CHINA_CASES:
            path = china_path(locale, service)
            result[path] = render_china_detail(locale, path, service)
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
    if check:
        extra = sorted(path.relative_to(directory).as_posix() for path in directory.rglob("*")
                       if path.is_file() and path.relative_to(directory).as_posix() not in rendered)
        if extra:
            raise ValueError("unexpected generated site file: " + extra[0])
    return {"status": "passed", "check": check,
            "files": {name: digest(value.encode("utf-8")) for name, value in rendered.items()}}
