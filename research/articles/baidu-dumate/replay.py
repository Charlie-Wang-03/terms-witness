"""Three-valued search for DuMate training claims, then row-wise Lean replay."""
from collections import Counter
from itertools import product
from pathlib import Path
import argparse
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
NO, UNKNOWN, YES = range(3)


def evaluate(row):
    # One item, one planned use, one claimant. "grant" includes evidence
    # of a specific onward grant for a downstream claimant.
    grant, training, direct, data, safe, at_queue, at_use = row
    basis = min(grant, training)
    shared = min(direct, data)
    channel = min(shared, training, safe, 2 - at_use)
    linked = min(basis, max(2 - shared, min(safe, 2 - at_use)))
    result = [channel]
    for prior in (basis, linked):
        revised = min(prior, 2 - at_use)
        result.extend((prior, min(prior, 2 - at_queue),
                       min(prior, 2 - min(direct, at_use)), revised,
                       min(revised, max(2 - shared, safe))))
    return tuple(result)


def search():
    counts = Counter()
    for row in product(range(3), repeat=7):
        grant, training, direct, data, safe, at_queue, at_use = row
        values = evaluate(row)
        channel, broad, linked = values[0], values[1], values[6]
        counts["rows"] += 1
        if at_use == YES and broad == YES:
            counts["off_broad"] += 1
            if direct == data == safe == YES:
                counts["matched_off"] += 1
                assert channel == linked == NO
        if broad == YES and linked == NO:
            counts["opposed"] += 1
        assert values[5] == values[10] == values[9]
        for n, view in ((1, "broad"), (6, "linked")):
            prior, snapshot, local, revised, harmonized = values[n:n+5]
            if prior == YES:
                assert (harmonized == NO) == (at_use == YES or direct == data == YES and safe == NO)
                counts[view + "_loss"] += harmonized == NO
                counts[view + "_pending"] += harmonized == UNKNOWN
                counts[view + "_kept"] += harmonized == YES
            assert revised <= prior
            if at_use == NO:
                assert prior == revised
            if at_use == UNKNOWN and prior == YES:
                assert revised == UNKNOWN
            if at_use == YES:
                assert revised == NO
                counts[view + "_queue_residual"] += snapshot == YES
                counts[view + "_local_residual"] += local == YES
            if at_use == NO and prior == YES and snapshot == NO:
                counts[view + "_queue_loss"] += 1
        yield row, values
    print(dict(sorted(counts.items())))


def compare(rows):
    source = (HERE / "Training.lean").read_text(encoding="utf8")
    program = source + """
open DuMateTraining in
#eval show IO Unit from do
  let ts := [Lean4Terms.Truth.no, .unknown, .yes]
  for g in ts do
    for t in ts do
      for d in ts do
        for a in ts do
          for s in ts do
            for q in ts do
              for u in ts do
                let x : Use := ⟨g,t,d,a,s,q,u⟩
                let encode : Lean4Terms.Truth → String
                  | .no => "0" | .unknown => "1" | .yes => "2"
                IO.println ("ROW " ++ String.join (([g,t,d,a,s,q,u] ++ results x).map encode))
"""
    proc = subprocess.run(["lake", "env", "lean", "--stdin"], cwd=ROOT,
                          input=program.encode(), capture_output=True)
    if proc.returncode:
        raise RuntimeError((proc.stdout + proc.stderr).decode(errors="replace")[:1600])
    actual = [line[4:] for line in proc.stdout.decode().splitlines() if line.startswith("ROW ")]
    for (row, expected), line in zip(rows, actual, strict=True):
        if line != "".join(map(str, row + expected)):
            raise ValueError((row, expected, line))
    print(len(actual), "rows matched Lean")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--search-only", action="store_true")
    args = parser.parse_args()
    samples = list(search())
    for x in [(YES, YES, direct, YES, YES, NO, off)
              for direct in (YES, NO) for off in (YES, UNKNOWN, NO)]:
        print(x, evaluate(x))
    if not args.search_only:
        compare(samples)
