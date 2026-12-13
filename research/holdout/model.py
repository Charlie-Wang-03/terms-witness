"""Transport unseen agreement symbols through the fixed Lean vocabulary, without training."""
import json
import re
from pathlib import Path

from lean4terms import agreements, certify, studies
from lean4terms.corpus import ROOT, digest
from lean4terms.studies import require
from extract import extract, spans

HOME = Path(__file__).resolve().parent
SOURCES = studies.load(HOME / "sources.json")
FORCE = dict(d="duty", b="ban", p="permission", w="power", e="effect", l="liability",
             a="advice", f="effort", m="possibility", x="disclaimer", n="noDuty")
NOTES = {"layout", "scope", "qualifications", "examples", "channel", "external", "excluded"}
FIELDS = ("required", "excluded", "any_of")


def freeze():
    lock = studies.load(HOME / "lock.json")
    require(digest((HOME / "protocol.md").read_bytes()) == lock["protocol"], "Protocol drift")
    for p, h in lock["files"].items():
        require(digest((ROOT / p).read_bytes()) == h, "Engine drift " + p)
    for directory, suffix in [("src/lean4terms", "py"), ("Lean4Terms", "lean")]:
        files = {p.relative_to(ROOT).as_posix() for p in (ROOT / directory).rglob("*." + suffix)}
        require(files <= lock["files"].keys(), "Additional engine code")
    return lock["commit"]


def check_source(name, data, full):
    p = HOME / (name + ".rules")
    require(digest(p.read_bytes()) == data["rules_sha256"], "Rules changed " + name)
    last = -1
    for a, b, sha in data["spans"]:
        require(a == last+1 and a < b and re.fullmatch("[a-f0-9]{64}", sha), "Span")
        last = b
    if full:
        folder = ROOT / ".cache/field"
        key = data["cache"]
        for src in [*data["evidence"], dict(key=key, url=data["body_url"],
                                           sha256=data["raw_sha256"], observed_at=data["observed_at"])]:
            sub = folder / src["key"]
            meta = studies.load(sub / "response.json")
            require(meta["request"] == src["url"] and meta["exit"] == 0 and
                    meta["observed_at"] == src["observed_at"] and meta["info"].startswith("200 ") and
                    digest((sub / "body").read_bytes()) == src["sha256"], "Source drift")
        lines = extract(key, (folder/key/"body").read_bytes())
        text = "\n".join(lines).encode()
        require(text == (folder/key/"body.txt").read_bytes() and digest(text) == data["text_sha256"]
                and list(spans(lines)) == data["spans"], "Extraction drift")
    return p.read_text(encoding="utf-8")


def parse_rule(group):
    head, *rest = group.split()
    actor, other = {"u": ("user", "provider"), "p": ("provider", "user")}[head[0]]
    require(len(head) == 2, head)
    args = {"action": [], **{k: [] for k in FIELDS}}
    key = "action"
    for word in rest:
        if word[0] in "+!?":
            key = dict(zip("+!?", FIELDS))[word[0]]
            word = word[1:]
        require(re.fullmatch(r"\w+", word) and word not in args[key], "Invalid symbol " + word)
        args[key].append(word)
    actions = args.pop("action")
    require(actions, "Empty rule")
    for action in actions:
        yield dict(action=action, actor=actor, force=FORCE[head[1]], counterpart=other,
                   reading="common", way="direct", overrides=[], **args)


def units(name, data, full):
    records = []
    for line in check_source(name, data, full).splitlines():
        ix, spec = line.split(" ", 1)
        start, *end = map(int, ix.split("-"))
        require(start == len(records) and (not end or spec in NOTES), "Coverage " + line)
        for _ in range(start, (end or [start])[0] + 1):
            if spec in NOTES:
                records.append((spec, []))
            else:
                records.append(("", [r for g in spec.split(";") for r in parse_rule(g)]))
    require(len(records) == len(data["spans"]), "Incomplete edition")
    return records


def symbols(records):
    # Constructors are nominal IDs here. No hint, alias, type or facet is derived from a slot.
    a, b = (ROOT / "Lean4Terms/Domains/Terms/Vocabulary.lean").read_text(
        encoding="utf-8").split("inductive Action")
    facts, actions = [set(re.findall(r"«(\w+)»", t)) for t in (a, b)]
    rules = [r for _, rs in records for r in rs]
    f = {v for r in rules for k in FIELDS for v in r[k]}
    u = {r["action"] for r in rules}
    slots = {}
    for names, pool in [(f & u, facts & actions), (f - u, facts - actions), (u - f, actions - facts)]:
        require(len(names) <= len(pool), "Vocabulary capacity exceeded")
        slots.update(zip(sorted(names), sorted(pool)))
    require(len(slots) == len(set(slots.values())), "Symbol collision")
    return slots


def lean_rule(r, slots):
    def values(k):
        return certify.values(certify.atom(slots[v]) for v in r[k])
    return (f'express .{r["actor"]} .{r["force"]} .{r["counterpart"]} '
            f'[{certify.atom(slots[r["action"]])}] ⟨{values("required")}, '
            f'{values("excluded")}, {values("any_of")}⟩')


def module(name, data, records, slots):
    ns = "Lean4Terms.Corporations." + name.replace("/", ".")
    txt = ["import Lean4Terms.Domains.Terms.Agreement", "open Lean4Terms.Agreements",
           "namespace " + ns, "set_option maxRecDepth 8000", "set_option maxHeartbeats 8000000"]
    clauses = []
    for n, ((reason, rs), (a, _, sha)) in enumerate(zip(records, data["spans"], strict=True)):
        sym = "block" + str(n)
        groups = certify.values(lean_rule(r, slots) for r in rs)
        txt.append(f'def {sym} : Clause := clause {a} "P{n}" "{sha}" {groups} [] [] "{reason}"')
        clauses.append(sym)
    version, operator = [json.dumps(data[k], ensure_ascii=False) for k in ("version", "operator")]
    txt += [f'def agreement : Agreement := ⟨{version}, {operator}, {certify.values(clauses)}⟩',
            "theorem inputsChecked : agreement.checked = true := by decide +kernel", "end " + ns]
    return ns, "\n".join(txt)+"\n"


def compile_one(name, data, folder, log, full):
    key = data["cache"]
    records = units(name, data, full)
    slots = symbols(records)
    rev = {v: k for k, v in slots.items()}
    ns, body = module(name, data, records, slots)
    stem = folder / ns.replace(".", "/") / "Agreement"
    stem.parent.mkdir(parents=True, exist_ok=True)
    stem.with_suffix(".lean").write_bytes(body.encode())
    (folder / (key+"-slots.json")).write_bytes(json.dumps(slots, ensure_ascii=False).encode())
    agreements.invoke(["lake", "env", "lean", "-R", str(folder), "-o", str(stem.with_suffix(".olean")),
                       str(stem.with_suffix(".lean"))], folder=folder, name=key+"-compile", log=log)
    src = "import Lean\n" + body + agreements.EXPORT
    src += (f"#eval IO.println (exportAgreement {ns}.agreement).compress\n"
            f"#print axioms {ns}.inputsChecked\n")
    raw = agreements.invoke(["lake", "env", "lean", "--stdin"], src, folder, key+"-export", log)
    from lean4terms import analyzers
    log[key+"-deps"] = analyzers.audit(raw, {ns+".inputsChecked"})
    doc = json.loads(raw.splitlines()[0], object_pairs_hook=studies.unique)
    require(doc["checked"] and doc["version"] == data["version"] and doc["operator"] == data["operator"],
            "Agreement identity")
    doc["module"] = ns + ".Agreement"
    for n, (c, (reason, rules)) in enumerate(zip(doc["clauses"], records, strict=True)):
        a, b, sha = data["spans"][n]
        require(c["start"] == a and c["hash"] == sha and c["locator"] == f"P{n}"
                and c["reason"] == reason, "Disconnected clause")
        c.update(sha256=sha, end=b, scope_hint="personal_candidate", symbol=f"{ns}.block{n}")
        for r in c["rules"]:
            r["action"] = rev[r["action"]]
            for k in FIELDS:
                r[k] = [rev[x] for x in r[k]]
        require(c["rules"] == rules, "Roundtrip " + c["locator"])
    return doc, slots
