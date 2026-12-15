"""Independent finite search and matching against the two Baidu Lean studies.

Run from the repository root after lake build. No network, no personal records.
The domains are experimental grids, not estimates of incidence.
"""
from itertools import product
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def incidents():
    # Known false, insufficient evidence, known true. The fee ground also requires
    # remaining paid rights. Tests vary identity and evidence, even for local measures.
    for op, same, breach, cause, paid in product(range(3), repeat=5):
        for wide, narrow in [(0, 0)] * 5 + [(1, 1), (2, 0), (2, 2)]:
            common = min(op, same, breach, cause)
            yield min(common, wide), min(common, narrow), min(common, narrow, paid)


def payments():
    # A distinct transaction assumption. Alternative grounds are the third axis.
    for tech, duplicate, unavailable, cooperation, confirmed, automatic, extra in product(range(3), repeat=7):
        filing = min(tech, max(duplicate, unavailable))
        review = min(filing, cooperation, confirmed)
        reserve = max(review, extra)
        yield review, automatic, min(review, automatic), reserve, min(automatic, 2 - reserve)


def times():
    # Expiry at 48, scheduled debit at 24. A zero display delay is feasible.
    for issue, cancel in product(range(25), range(49)):
        on_time = 48 - cancel >= 24
        a = on_time and issue < cancel
        b = on_time and 24 < cancel
        yield int(a), int(a or b), int(b)


def lean_source():
    files = [HERE / "Matrix.lean", HERE.parent / "baidu-netdisk/Settlement.lean"]
    contents = [path.read_text(encoding="utf-8") for path in files]
    imports = [line for text in contents for line in text.splitlines() if line.startswith("import ")]
    declarations = [text[text.index("namespace "):] for text in contents]
    return "\n".join(imports + declarations) + """
open Lean4Terms Lean4Terms.Agreements Lean4Terms.Analysis.Baidu.LinkedAccounts
open Lean4Terms.Analysis.Baidu.Priority BaiduMatrix BaiduSettlement

def tri := [Truth.no, .unknown, .yes]
def digit : Truth → Nat | .no => 0 | .unknown => 1 | .yes => 2
def emit (xs : List Truth) := IO.println (String.join (xs.map (toString ∘ digit)))

#eval show IO Unit from do
  for op in tri do
    for same in tri do
      for violation in tri do
        for cause in tri do
          for paid in tri do
            for m in [Measure.appWarning, .translationFreeze, .tiebaRemoval, .mapDormancy,
              .cloudOrderStop, .cloudSiteExit, .localBan, .unifiedBan] do
              let x : Incident := ⟨op, same, violation, cause, m, paid⟩
              emit [blackout (facts .localCounts x), proposed x .yes, retention (facts .unifiedOnly x)]

def transaction (tech twice unavailable supplied verified autoPay : Truth) : Evidence
  | .«产品技术原因» => tech
  | .«购买时重复扣款» => twice
  | .«无法享受所购服务» => unavailable
  | .«提供信息并配合» => supplied
  | .«核实属实» => verified
  | .«续费委托默认方式支付» => autoPay
  | _ => .unknown

#eval show IO Unit from do
  for t in tri do
    for d in tri do
      for u in tri do
        for c in tri do
          for v in tri do
            for a in tri do
              for extra in tri do
                let s := transaction t d u c v a
                let out := amended s extra
                emit [(options s).1, (options s).2, (strict s) .«同一事项冲突», out.1, out.2]

#eval show IO Unit from do
  for issue in List.range 25 do
    for cancel in List.range 49 do
      if h : issue ≤ 24 then
        let c : Cycle := ⟨48,issue,cancel,cancel,24,h,Nat.le_refl _,rfl⟩
        let flag := fun b : Bool => if b then "1" else "0"
        let i := decide (c.instructed < c.cancel)
        let e := decide (c.debit < c.cancel)
        let t := decide (c.cancel + 24 ≤ c.due)
        IO.println (flag (t && i) ++ flag (t && (i || e)) ++ flag (t && e))
"""


def replay():
    cmd = ["lake", "env", "lean", "--stdin"]
    output = subprocess.run(cmd, input=lean_source().encode(), stdout=subprocess.PIPE, cwd=ROOT)
    lines = output.stdout.decode().splitlines()
    if output.returncode:
        raise RuntimeError("\n".join([line for line in lines if not line.isdigit()][:30]))
    actual = iter(line for line in lines if line.isdigit())
    groups = [list(search()) for search in (incidents, payments, times)]
    for group, rows in zip(("incidents", "payments", "times"), groups, strict=True):
        for i, row in enumerate(rows):
            expected = "".join(map(str, row))
            observed = next(actual, None)
            if observed != expected:
                raise ValueError((group, i, expected, observed))
        print(group, len(rows), "matched")
    if next(actual, None) is not None:
        raise ValueError("Unexpected extra classifications")
    cases, charges, cycles = groups
    print("Positive local-only differences", sum(w == 2 and n != 2 for w, n, _ in cases))
    print("Two positive refund signals", sum(r[2] == 2 for r in charges))
    print("After reservation", sum(r[3:] == (2, 2) for r in charges))
    print("Instruction overlap, one edit, both edits", *(sum(col) for col in zip(*cycles)))


if __name__ == "__main__":
    replay()
