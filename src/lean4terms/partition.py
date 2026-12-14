"""Recover clause starts from original layout without changing canonical character offsets."""
import json
import re
import unicodedata

from .corpus import ROOT, Extractor, digest
from .studies import load, require


PRIORITY = {"tr": 5, "td": 4, "th": 4, "li": 3, "div": 0}


class Blocks(Extractor):
    """Use the canonical extractor’s fragments, including collapsed whitespace."""

    def __init__(self):
        super().__init__()
        self.marks = {}
        self.depths = []

    def handle_starttag(self, tag, attrs):
        super().handle_starttag(tag, attrs)
        if tag in ("ol", "ul"):
            self.depths.append(tag)
        if tag in ("li", "p", "h1", "h2", "h3", "h4", "h5", "h6", "div", "br",
                   "tr", "td", "th", "dt", "dd", "section", "article", "blockquote"):
            pos = len(self.parts)
            old = self.marks.get(pos, ("div", 0))[0]
            if PRIORITY.get(tag, 2) >= PRIORITY.get(old, 2):
                self.marks[pos] = (tag, len(self.depths))

    def handle_endtag(self, tag):
        if tag in ("ol", "ul") and self.depths:
            self.depths.pop()
        super().handle_endtag(tag)

    def offsets(self, text):
        pos, space = 0, False
        marks = {}
        for i, part in enumerate(self.parts):
            if i in self.marks:
                tag, depth = self.marks[i]
                idx = pos + int(space and pos > 0)
                old = marks.get(idx, ("div", 0))[0]
                if PRIORITY.get(tag, 2) >= PRIORITY.get(old, 2):
                    marks[idx] = (tag, depth)
            for tok in re.findall(r"\s+|\S+", unicodedata.normalize("NFC", part)):
                if tok.isspace():
                    space = True
                else:
                    pos += int(space and pos > 0)
                    space = False
                    if not text.startswith(tok, pos):
                        raise ValueError(f"Extraction offset mismatch at {pos}")
                    pos += len(tok)
        if pos != len(text):
            raise ValueError("Incomplete extraction")
        return {i: v for i, v in marks.items() if i < len(text)}


def hongguo_text(raw):
    """Recover visible paragraphs of the public agreement, without executing page code."""
    response = json.loads(raw)
    require(response["code"] == 0 and response["data"]["id"] == "6763e6f5db2a990038bf4519",
            "Hongguo document identity")
    doc = json.loads(response["data"]["configText"])["doc"]
    require(doc["type"] == "doc", "Hongguo document type")
    paragraphs, marks, offset = [], {}, 0
    for block in doc["content"]:
        tag = {"header": "h3", "paragraph": "p", "attributtorblock": "p"}[block["type"]]
        fragments = []
        for node in block.get("content", []):
            require(node["type"] in {"text", "link"}, "Unexpected Hongguo inline element")
            fragments.append(node["text"] if node["type"] == "text" else node["attrs"]["text"])
        line = re.sub(r"\s+", " ", unicodedata.normalize("NFC", "".join(fragments))).strip()
        if line:
            marks[offset] = (tag, 0)
            paragraphs.append(line)
            offset += len(line) + 1
    return "\n".join(paragraphs), marks


def local_text(v, archive):
    folder = ROOT / ".cache" / ("versions" if archive else "sources")
    stem = v["raw_sha256"] if archive else v["id"]

    def fetch(suffix, key):
        raw = (folder / (stem + suffix)).read_bytes()
        require(digest(raw) == v[key + "_sha256"] and len(raw) == v[key + "_bytes"],
                v["id"] + " " + key)
        return raw

    text = fetch(".txt", "normalized").decode("utf-8")
    if v["normalizer"] == "hongguo_document_v1":
        recovered, marks = hongguo_text(fetch(".json", "raw"))
        require(text == recovered, v["id"] + " document text")
        return text, marks
    raw = fetch(".pdf" if archive else ".html", "raw")
    if "rendered_sha256" in v:
        raw = fetch(".dom.html", "rendered")
    if archive:
        return text, pdf_blocks(text)
    if v["normalizer"] == "feishu_embedded_text_v1":
        return text, {m.start(): ("p", 0) for m in re.finditer(r"(?m)^\S", text)}
    parser = Blocks()
    parser.feed(raw.decode("utf-8-sig"))
    return text, parser.offsets(text)


def pdf_blocks(text):
    """Retain line-wrapped continuations with their paragraph in the US archive."""
    starts, prev = {}, ""
    for m in re.finditer(r"[^\n\f]+", text):
        line = m[0].strip()
        prefix = text[max(0, m.start() - 2):m.start()]
        if (not prev or "\f" in prefix or prefix == "\n\n" or
                re.match(r"^(?:\d{1,2}|[a-z]|[ivx]{1,6})[.)]\s|^[-•●]\s", line) or
                (len(prev) < 70 and not prev.endswith((",", "-", " and", " the")))):
            starts[m.start()] = ("p", 0)
        prev = line
    return starts


# Headings and numbered paragraphs share the same visible numbering in some editions.
# Only recognize identifiers at block starts. A clause citation inside a sentence is not a heading.
NUM = r"[0-9０-９]{1,3}"
HAN = r"[一二三四五六七八九十百零〇]{1,5}"
SIGNS = (rf"(?:[（(]\s*(?:{NUM}|{HAN}|[a-zA-Z]|[ivxIVX]{{2,6}})\s*[）)]|"
         rf"{NUM}(?:[.．]{NUM}){{1,5}}[.．]?(?!\d)|"
         rf"(?:{HAN}|{NUM})[、.．)）](?!\d)|"
         rf"第(?:{NUM}|{HAN})[条节章部分]+|(?:[a-zA-Z]|[ivxIVX]{{2,6}})[.、)）](?![a-zA-Z]\.)|[①-⑳])")
PREFIX = re.compile(SIGNS)
INLINE = re.compile(r"[（(](?:[0-9]{1,3}|[a-zA-Z]|[ivxIVX]{2,6})[）)]|[①-⑳]")


def marker(s):
    m = PREFIX.match(s)
    if m:
        if "①" <= m[0][0] <= "⑳":
            return m[0]
        return unicodedata.normalize("NFKC", re.sub(r"\s+", "", m[0]))
    if re.match(r"^\d{1,2}\s+[\u4e00-\u9fff]", s):
        return s.split()[0]
    return ""


def ranges(alias, text, marks, profile):
    body = profile["body"]
    if body == "volcengine":
        guide = load(ROOT / "research/studies/volcengine/sections.json")[alias]
        body = [guide["start"], guide["end"]]
    lo, hi = body
    toc, stop = profile.get("contents", (hi, hi))
    require(0 <= lo < hi <= len(text) and lo <= toc <= stop <= hi, alias + " boundaries")
    cuts = {0, len(text), lo, hi, toc, stop}
    # Page chrome still gets a range but never contributes clauses.
    for i in marks:
        if lo < i < hi and not text[lo:i].isspace():
            cuts.add(i)
    for i in profile.get("split", []):
        require(lo < i < hi, alias + " split")
        cuts.add(i)
    cuts.difference_update(profile.get("join", []))
    ordered = sorted(cuts)
    for start, end in zip(ordered, ordered[1:]):
        if not lo <= start < hi:
            continue
        for found in INLINE.finditer(text, start, end):
            i = found.start()
            if i in profile.get("inline_refs", []):
                continue
            if alias in ("A", "P", "M", "MSA25", "V", "S", "L", "E", "K", "N", "C", "CC", "CM", "TK"):
                if not text[i-1].isspace():
                    continue  # plurals and statute references
                if found[0][1].isdigit() and i not in profile.get("enumeration", []):
                    continue  # dates, amounts, section references
            if i > start and text[start:i].strip():
                cuts.add(i)
    ordered = sorted(cuts)
    for start, end in zip(ordered, ordered[1:]):
        raw = text[start:end]
        s = raw.strip(" \t\n\r\f\u200b\ufeff")
        tag, depth = marks.get(start, ("p", 0))
        token = marker(s)
        if not lo <= start < hi:
            kind, token = "chrome", ""
        elif toc <= start < stop or (alias == "M" and s in ("Top of page", "Print")):
            kind = "contents"
        elif not s or s in (".", "。", "💡"):
            kind = "separator"
        elif tag in ("td", "th", "tr"):
            kind = "row" if tag == "tr" else "cell"
        elif re.match(r"^(?:附录|附則|附件|Appendix\b|Exhibit\b|Annex\b)", s, re.I):
            kind = "appendix"
        elif re.match(r"^(?:更新日期|生效日期|发布日期|最新生效|发布时间|更新时间|Last (?:updated|revised)|Published:|Effective:)", s, re.I):
            kind = "date"
        elif start in profile.get("titles", []):
            kind = "title"
        elif tag.startswith("h") or start in profile.get("heads", []):
            kind = "heading"
        elif token:
            kind = "item" if token.startswith("(") or token[0].isalpha() and token.isascii() else "number"
        elif tag == "li" or s.startswith(("·", "•", "●", "▪")):
            kind = "item"
        else:
            kind = "paragraph"
        yield start, end, kind, token, depth, digest(raw.encode())
