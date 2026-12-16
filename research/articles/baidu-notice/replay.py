"""Exhaust each rule's own facts, then join selected rules on shared facts.

Run after lake build. No private source files or generated audit exports needed.
"""
import argparse
import csv
from itertools import product
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "src"))
from lean4terms import agreements, inventory

# One row per lead. A positive applicability result says nothing about performance.
CASES = [
    ("BA", "免另行通知能免去网盘会员更新告知吗", "BA", 339, "另行通知更新", "BV", 877, "告知更新"),
    ("BN", "收费维护能沿用免费变动免通知吗", "BN", 6341, "事先通告", "BN", 6234, "通知变更中断终止"),
    ("BV", "发送等于接受会员条款变更吗", "BV", 7831, "发送日视为送达", "BV", 877, "视为接受变更"),
    ("BR", "修改免个别通知能替代续费提醒吗", "BR", 1259, "个别通知", "BR", 1421, "提前五日显著通知"),
    ("BP", "维护免责可以省掉预告努力吗", "BP", 12101, "收费服务中断责任", "BP", 12101, "尽可能预先通告"),
    ("BT", "维护免责可以省掉预告努力吗", "BT", 6569, "收费服务中断责任", "BT", 6569, "尽可能预先通告"),
    ("BM", "当日送达等于接受新版吗", "BM", 11875, "当日视为送达", "BM", 1116, "视为接受变更"),
    ("BF", "一般送达条款足以判断收费预告义务吗", "BF", 8853, "发送或发布日视为送达", "BF", 1640, "事前页面通知或公告"),
    ("BE", "功能调整权排除事前通知吗", "BE", 7904, "单方变更内容期限标准", "BE", 7971, "事前页面通知或公告"),
    ("BI", "发送能推出用户承担迟收损失吗", "BI", 8283, "发送日视为送达", "BI", 8283, "未及时收取通知损失及后果"),
    ("BJ", "扣款前通知的许可排除显著提示义务吗", "BJ", 1751, "扣款前通知", "BJ", 2213, "接受前或到期前五日显著提示"),
    ("BW", "故障免责能排除另有计划的维护公告吗", "BW", 8577, "暂停期间损失责任", "BW", 8577, "事先公告"),
    ("BC", "免单独通知等于免网站公布吗", "BC", 491, "单独通知", "BC", 9053, "网站公布修改结果"),
    ("BO", "发送改正通知能启动接到后的期限吗", "BO", 6987, "当日视为送达", "BO", 3552, "接通知后三工作日内改正"),
    ("BD", "提前通知义务能证明接受修订吗", "BD", 8410, "提前通知修订", "BD", 8410, "视为接受修订"),
    ("BDP", "续期扣费提示能替代调价通知吗", "BDP", 17765, "扣费日五日之前提示", "BDP", 17875, "通知续费调价"),
    ("BDI", "重大变更通知能替代削减权利所需的同意吗", "BDI", 17476, "通过可触达方式通知", "BDI", 17421, "削减政策权利"),
]
NO, OPEN, YES = range(3)
VALUES = (NO, OPEN, YES)

TABLES = """
open Lean4Terms Lean4Terms.Agreements
def grid : List Fact → List Evidence
  | [] => [fun _ => .unknown]
  | f :: fs =>
    let rest := grid fs
    [Truth.no, Truth.unknown, Truth.yes].flatMap fun v =>
      rest.map fun s => fun key => if key == f then v else s key

def checkTable (r : Rule) : String :=
  String.ofList ((grid (r.gate.inputs.map Prod.fst).eraseDups).map fun s =>
    match r.gate.eval s with
    | .yes => '2'
    | .no => '0'
    | .unknown => '1')

def dumpEdition (k : String) (a : Agreement) : IO Unit := do
  IO.println ("GRID " ++ k ++ " " ++ (toJson (exportAgreement a, a.rules.map checkTable)).compress)
"""


def extract():
    keys = [case[0] for case in CASES]
    if len(set(keys)) != len(keys):
        raise ValueError("Repeated edition")
    imports = [f"import {agreements.namespace(k)}.Agreement" for k in keys]
    exports = [f'#eval dumpEdition "{k}" {agreements.namespace(k)}.agreement' for k in keys]
    program = "\n".join(["import Lean", *imports, agreements.EXPORT, TABLES, *exports])
    proc = subprocess.run(["lake", "env", "lean", "--stdin"], cwd=ROOT,
                          input=program.encode(), capture_output=True)
    lines = proc.stdout.decode().splitlines()
    if proc.returncode:
        raise RuntimeError("\n".join(l[:300] for l in lines if not l.startswith("GRID "))[:1600]
                           + proc.stderr.decode(errors="replace")[:800])
    docs = {}
    for line in lines:
        if line.startswith("GRID "):
            _, k, body = line.split(" ", 2)
            if k in docs:
                raise ValueError(k)
            docs[k] = json.loads(body)
    if set(docs) != set(keys):
        raise ValueError(set(docs) ^ set(keys))
    return docs


def inputs(r):
    return list(dict.fromkeys(r["required"] + r["any_of"] + r["excluded"]))


def evaluate(r, s):
    required = min((s[f] for f in r["required"]), default=YES)
    alternative = max((s[f] for f in r["any_of"]), default=YES)
    permitted = min((2 - s[f] for f in r["excluded"]), default=YES)
    return min(required, alternative, permitted)


def scan(docs):
    records = inventory.load_all()
    rules, totals = {}, {}
    for key, (doc, tables) in docs.items():
        agreements.reconcile(key, doc, records[key])
        source = [(c["start"], r) for c in doc["clauses"] for r in c["rules"]]
        count = exceptions = missing = 0
        for (start, r), table in zip(source, tables, strict=True):
            names = inputs(r)
            expected = []
            for row in product(VALUES, repeat=len(names)):
                s = dict(zip(names, row))
                actual = evaluate(r, s)
                expected.append(str(actual))
                # Abbreviated rule suppresses only express exclusions.
                short = evaluate(dict(r, excluded=[]), s)
                exceptions += short == YES and actual == NO
                missing += short == YES and actual == OPEN
            if "2" not in expected or "".join(expected) != table:
                raise ValueError((key, start, r["action"]))
            count += len(expected)
            rules.setdefault((key, start, r["action"]), []).append(r)
        totals[key] = len(doc["clauses"]), len(source), count, exceptions, missing
    return rules, totals


def comparisons(rules):
    for k, question, a, i, x, b, j, y in CASES:
        left, = rules[a, i, x]
        right, = rules[b, j, y]
        if any(r["reading"] != "common" or r["way"] != "direct" for r in (left, right)):
            raise ValueError(k)
        facts = list(dict.fromkeys(inputs(left) + inputs(right)))
        for row in product(VALUES, repeat=len(facts)):
            s = dict(zip(facts, row))
            yield k, question, s, evaluate(left, s), evaluate(right, s)


def check_sheet(rules, totals, rows):
    sheet = Path(__file__).with_name("search.md").read_text(encoding="utf8")
    lines = [line.strip("|").split("|") for line in sheet.splitlines()
             if line.startswith("| B")]
    for cells, (k, question, a, i, _, b, j, _) in zip(lines, CASES, strict=True):
        key, stats, anchors, label, counts, control = (v.strip() for v in cells)
        right = [r for code, _, _, l, r in rows if code == k and l == YES]
        pair = f"{i} → {j}" + (f"（{b}）" if a != b else "")
        if (key != k or label != question or anchors != pair
                or tuple(map(int, stats.split("/"))) != totals[k][2:]
                or list(map(int, counts.split("/"))) != [right.count(x) for x in VALUES]):
            raise ValueError("Stale search row " + k)
        start, description = control.split(" ", 1)
        action, exception = description.split("，")
        rule, = rules[k, int(start), action]
        state = {f: YES for f in rule["required"]}
        state.update({f: NO for f in rule["excluded"]})
        if (exception not in rule["excluded"] or rule["any_of"]
                or [evaluate(rule, {**state, exception: v}) for v in VALUES] != [YES, OPEN, NO]):
            raise ValueError("Exception check " + k)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--csv", type=Path, help="write a new paired input table")
    parser.add_argument("--check", action="store_true", help="verify the documented grid and controls")
    args = parser.parse_args()
    rules, totals = scan(extract())
    rows = list(comparisons(rules))
    if args.check:
        check_sheet(rules, totals, rows)
    print("edition units effects assignments exclusion_no exclusion_unknown | left_yes: right_no unknown yes")
    for k, counts in totals.items():
        right = [r for key, _, _, l, r in rows if k == key and l == YES]
        if not right:
            raise ValueError("Empty premise " + k)
        print(k, *counts, "|", *(right.count(x) for x in VALUES))
    print("total", *map(sum, zip(*totals.values())), "paired rows", len(rows))
    if args.csv:
        with args.csv.open("x", encoding="utf-8-sig", newline="") as dest:
            writer = csv.writer(dest)
            writer.writerow(["代号", "推论", "输入", "左项适用", "右项适用"])
            for k, question, s, l, r in rows:
                labels = ["否", "未知", "是"]
                writer.writerow([k, question, "，".join(f"{f}={labels[v]}" for f, v in s.items()),
                                 labels[l], labels[r]])


if __name__ == "__main__":
    main()
