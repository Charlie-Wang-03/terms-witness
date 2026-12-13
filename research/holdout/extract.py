from html.parser import HTMLParser
import json
import re


class Text(HTMLParser):
    def __init__(self):
        super().__init__()
        self.body = []
        self.hide = 0

    def handle_starttag(self, tag, attrs):
        if tag in ("script", "style", "noscript", "svg", "template"):
            self.hide += 1
        if tag in ("p", "li", "br", "div", "hr", "h1", "h2", "h3", "h4", "h5", "h6", "tr"):
            self.body.append("\n")

    def handle_endtag(self, tag):
        if tag in ("script", "style", "noscript", "svg", "template"):
            self.hide -= 1
        if tag in ("p", "li", "div", "h1", "h2", "h3", "h4", "h5", "h6", "tr"):
            self.body.append("\n")

    def handle_data(self, data):
        if not self.hide:
            self.body.append(data.replace("\n", " "))


def paragraphs(markup):
    parser = Text()
    parser.feed(markup)
    parser.close()
    return [line.strip() for line in "".join(parser.body).splitlines() if line.strip()]

def extract(key, raw):
    page = raw.decode("utf-8")
    if key == "Bm":
        obj, _ = json.JSONDecoder().raw_decode(page[page.index("{\"pageid\""):])
        data, = [m["config"]["htmlObj"]["dangerHtml"] for m in obj["modules"].values()
                 if m.get("tag") == "pc-rich-text2"]
        return paragraphs(data)
    if key == "Aj":
        data = page.split("var agreementText = ''", 1)[1].split("var agreementHkText", 1)[0]
        pieces = re.findall(r"\+\s*'([^']*)'", data)
        if re.sub(r"\+\s*'[^']*'", "", data).strip(" \r\n\t;"):
            raise ValueError("Unexpected text fragments")
        return paragraphs("".join(pieces))
    lines = paragraphs(page)
    if key == "D":
        return lines[lines.index("Dropbox Terms of Service"):lines.index("Dropbox", 134)]
    if key == "G":
        return lines[42:lines.index("close", 274)]
    return lines


def spans(lines):
    from hashlib import sha256
    start = 0
    for line in lines:
        yield [start, start + len(line), sha256(line.encode()).hexdigest()]
        start += len(line) + 1
