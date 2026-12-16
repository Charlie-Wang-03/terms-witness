"""Independently enumerate selected amendment controls and replay Lean rows."""
from itertools import product
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
NO, UNKNOWN, YES = range(3)


def cases():
    for a, b, pa, pb in product(range(3), repeat=4):
        yield "notice", (a, b, pa, pb), (min(max(2-a, pa), max(2-b, pb)),)
    for e, r, o, live in product(range(3), repeat=4):
        yield "expiry", (e, r, o, live), (min(e, 2-r, 2-o), min(e, max(2-r, o)),
                                          min(e, 2-r), min(e, 2-r, 2-live))
    for r, p, d, changed in product(range(11), range(11), range(11), range(3)):
        # Day numbers, not offsets from expiry. A reminder may also give the new price.
        before = YES if d-r >= 5 else NO
        price = YES if d-p >= 5 else 2-changed
        yield "price", (r, p, d, changed), (before, min(before, price))
    for sent, receipt, now in product(range(8), repeat=3):
        if not sent <= receipt <= now:
            continue
        for fixed, direct, urgent in product(range(3), repeat=3):
            early = 2-fixed if now-sent > 3 else NO
            late = 2-fixed if now-receipt > 3 else NO
            yield "order", (sent, receipt, now, fixed, direct, urgent), (
                early, late, max(direct, late), max(min(direct, urgent), late))


PROGRAM = """
open BaiduNotice Lean4Terms Lean4Terms.Agreements
def number : Truth → Nat
  | .no => 0
  | .unknown => 1
  | .yes => 2
def row (group : String) (xs : List Nat) (ys : List Truth) : IO Unit :=
  IO.println ("CHECK " ++ group ++ " " ++ String.intercalate " " ((xs ++ ys.map number).map toString))
#eval show IO Unit from do
  let ts := [Truth.no, .unknown, .yes]
  for a in ts do
    for b in ts do
      for c in ts do
        for d in ts do
          row "notice" ([a,b,c,d].map number) [combined a b c d]
  for a in ts do
    for b in ts do
      for c in ts do
        for d in ts do
          let pair := expiryDraft a b d
          row "expiry" ([a,b,c,d].map number) [neither a b c, firstOnly a b c, pair.1, pair.2]
  for r in List.range 11 do
    for p in List.range 11 do
      for d in List.range 11 do
        for c in ts do
          row "price" [r,p,d,number c]
            [if advance r d then .yes else .no, priceCheck r p d c]
  for s in List.range 8 do
    for r in List.range 8 do
      for n in List.range 8 do
        if s ≤ r ∧ r ≤ n then
          for f in ts do
            for dir in ts do
              for urgent in ts do
                let newer := late r n f
                row "order" [s,r,n,number f,number dir,number urgent]
                  [late s n f, newer, either dir newer, stop dir urgent newer]
"""


def replay():
    text = (HERE / "Notice.lean").read_text(encoding="utf8") + "\n" + PROGRAM
    proc = subprocess.run(["lake", "env", "lean", "--stdin"], input=text.encode(),
                          cwd=ROOT, capture_output=True)
    lines = proc.stdout.decode().splitlines()
    if proc.returncode:
        raise RuntimeError("\n".join(l for l in lines if not l.startswith("CHECK "))[:2800]
                           + proc.stderr.decode(errors="replace")[:360])
    actual = (l.split()[1:] for l in lines if l.startswith("CHECK "))
    counts = {}
    for (name, xs, ys), lean in zip(cases(), actual, strict=True):
        if lean != [name, *map(str, xs + ys)]:
            raise ValueError((name, xs, ys, lean))
        counts[name] = counts.get(name, 0) + 1
    print("Matched", counts, "total", sum(counts.values()))


if __name__ == "__main__":
    replay()
