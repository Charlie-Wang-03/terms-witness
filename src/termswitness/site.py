"""Small static review site with explicit escaping and link validation."""
from html import escape
from html.parser import HTMLParser
from urllib.parse import urlparse
from .corpus import ROOT, digest, load_versions
from .coverage import calculate
from .validation import records, validate


def h(value):
    return escape(str(value), quote=True)


def safe_url(url):
    parsed = urlparse(url)
    if parsed.scheme not in ("https", "http") or not parsed.netloc:
        raise ValueError("unsafe external URL")
    return h(url)


class Links(HTMLParser):
    def __init__(self):
        super().__init__()
        self.links = []

    def handle_starttag(self, tag, attrs):
        if tag == "a":
            self.links += [dict(attrs).get("href", "")]


def page(title, body):
    nav = ' · '.join(f'<a href="{name}.html">{h(label)}</a>' for name, label in
                   [("index", "Home"), ("sources", "Sources"), ("cases", "Cases"),
                    ("findings", "Approved findings"), ("method", "Method"),
                    ("reproduce", "Reproduce"), ("contribute", "Contribute")])
    return ('<!doctype html>\n<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">'
            f'<title>{h(title)} · TermsWitness</title><style>body{{font:17px/1.55 system-ui,sans-serif;max-width:75ch;margin:2rem auto;padding:0 1rem;color:#182329}}'
            'nav{padding:.8rem 0;border-bottom:1px solid #ccd}a{color:#145a85}article{border-top:1px solid #ccd;margin-top:2rem}code{overflow-wrap:anywhere}small{color:#39434b}</style>'
            f'</head><body><header><strong>TermsWitness</strong><nav>{nav}</nav></header><main><h1>{h(title)}</h1>{body}</main>'
            '<footer><p>Research draft. Model results are distinct from legal conclusions; individual findings remain unapproved.</p></footer></body></html>\n')


def outputs():
    validate()
    counts = calculate()
    versions = load_versions()
    clauses = records("clauses")
    sources = {s["id"]: s for s in records("sources")}
    findings = records("findings")
    result = {}
    result["index.html"] = page("Selected terms and model checks",
        f'<p>Three US English source versions, {counts["fragments"]["declared"]} selected source fragments, {counts["cases"]} local model observations, {counts["formal_declarations"]} Lean declarations, {counts["lean_sat_witnesses"]} concrete Lean SAT witnesses.</p>'
        '<p>证明状态、语义复核、法律评估和公开批准分别记录。这里只覆盖选定片段，不代表整份协议已验证。</p>'
        '<p>Independent source-to-model review is pending. No company-defect finding is approved.</p>')
    version_html = []
    for v in versions:
        version_html.append(f'<article><h2>{h(v["agreement_id"])}</h2><p><a href="{safe_url(v["official_url"])}">Official page</a>. Observed {h(v["observed_at"])}; published {h(v["published_on"])}; effective {h(v["effective_on"])}; updated {h(v["last_updated_on"])}.</p><p>Raw SHA-256: <code>{h(v["raw_sha256"])}</code><br>Extracted text SHA-256: <code>{h(v["normalized_sha256"])}</code></p></article>')
    version_html.append('<h2>Selected source fragments</h2>')
    for c in clauses:
        s = sources[c["source_reference_id"]]
        version_html.append(f'<article><h3>{h(c["id"])}</h3><p><q>{h(s["excerpt"])}</q> — {h(c["paraphrase"])}</p><small>Version {h(c["agreement_version_id"])}; source offset {h(s["locator"]["start"])}–{h(s["locator"]["end"])} (normalized Unicode code points); semantic review {h(c["interpretation_status"])}.</small></article>')
    result["sources.html"] = page("Sources and selected fragments", ''.join(version_html))
    case_html = []
    for f in findings:
        axes = f["status_axes"]
        case_html.append(f'<article><h2>{h(f["title"])}</h2><p><strong>Local research observation · draft.</strong> {h(f["scenario"])}</p><p>{h(f["limitation"])}</p><h3>Assumptions</h3><ul>' + ''.join(f'<li>{h(a)}</li>' for a in f["assumptions"]) + '</ul>' +
                         f'<p>Proof: {h(axes["proof"])}; semantic: {h(axes["semantic"])}; legal: {h(axes["legal"])}; publication: {h(axes["publication"])}.</p><p>Input fingerprint: <code>{h(f["dependency_sha256"])}</code></p></article>')
    result["cases.html"] = page("Three bounded model cases", ''.join(case_html))
    approved = [f for f in findings if f["status_axes"]["publication"] in ("approved", "published") and f["actual_company_defect_claim"]]
    result["findings.html"] = page("Approved public findings", '<p>No approved company-defect findings.</p>' if not approved else ''.join(f'<p>{h(f["title"])}</p>' for f in approved))
    result["method.html"] = page("Method and limits", '<p>Official response bytes are stored privately and hashed separately from extracted text. Public metadata and short quotations can be checked without the private cache. A full check reads every cached response and verifies each source span.</p><p>Z3 proposes finite model witnesses. A separate Python evaluator replays them, and Lean checks three concrete witnesses and registered model theorems. These results do not independently validate the source-to-model interpretation or establish a legal violation.</p>')
    result["reproduce.html"] = page("Reproduce locally", '<p>With Python 3.12, uv, Lean 4.36.0 and the locked dependencies installed, run <code>uv sync --frozen</code> and then <code>python scripts/clean_gate.py --require-no-private-cache</code> in a clean checkout.</p><p>Full verification additionally requires ignored private files in <code>.cache/sources/</code>.</p>')
    result["contribute.html"] = page("Contribute and review", '<p>See CONTRIBUTING.md in the repository. Independent semantic review must inspect source context, exceptions, timing assumptions and model mappings. Publishing an individual company-defect finding requires separate approval.</p>')
    for name, content in result.items():
        parser = Links()
        parser.feed(content)
        for href in parser.links:
            if ":" in href:
                safe_url(href)
            elif href.endswith(".html") and href not in result:
                raise ValueError("broken site link in " + name)
    return result


def build(check=False):
    rendered = outputs()
    directory = ROOT / "site"
    if not check:
        directory.mkdir(parents=True, exist_ok=True)
    for name, content in rendered.items():
        path = directory / name
        if check:
            if not path.exists() or path.read_text(encoding="utf-8") != content:
                raise ValueError("site baseline missing or differs: " + name)
        else:
            path.write_text(content, encoding="utf-8", newline="\n")
    return {"status": "passed", "check": check, "files": {name: digest(value.encode("utf-8")) for name, value in rendered.items()}}
