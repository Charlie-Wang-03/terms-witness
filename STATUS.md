# TermsWitness status

Updated 2026-12-11. This file records the local state of the bilingual site update. For hosted results, inspect the repository's GitHub Actions and Pages deployment state.

## Current reading-content update

Starting point: clean `main` at `31ec54b`, with the bilingual site deployed and its prior local and hosted public gates passed. The user authorized four prioritized reading improvements. M6 public presentation now includes question-led case openings; a three-step explanation and case-specific timeline, branch diagram, or endpoint table; a bilingual beginner guide with a complete worked example and glossary; and a visible excerpt-to-interpretation-to-model-to-witness path in every case. All 22 HTML pages are generated from the existing records and a separate bilingual presentation layer. The existing three draft observations and official excerpts remain the source and scope boundary. Local public gate and fresh publication boundary audit passed; no blocker identified. Current phase: authorized push and hosted verification.

## Current website update

Starting point: clean `main` at `6030e5e`, with seven generated HTML pages and the shared local/CI public gate. The user authorized a bilingual website redesign and deployment, using the public lean-cn-law website and source repository as a frontend and content-presentation reference. M6 site presentation is implemented: 20 HTML pages (10 English root, 10 Chinese under `/zh-CN/`) plus two local assets are generated deterministically from the same records and a separate Chinese presentation layer. The home page presents public and technical paths; the three cases have standalone pages, and the site includes mobile navigation, contents navigation, reading progress, theme memory, and filtering of 15 excerpts. The exact local public gate and fresh publication boundary audit passed. Current phase: authorized deployment; hosted CI and Pages must be checked after push. Draft findings and semantic review status remain unchanged.

## Technical package

- Python 3.12, locked `uv` dependencies, Lean 4.36.0, and the root `tw` CLI are implemented.
- Three official US English source versions have separate raw-response and extracted-text SHA-256 values. Fifteen selected excerpts and their locators are tracked; full responses remain in the ignored private cache.
- The public project has three bounded models, seven Z3 queries (four SAT, three UNSAT), four independent Python SAT replays, three concrete Lean witnesses, and 26 registered Lean declarations. The axiom audit found 18 declarations with no axiom dependencies and eight with only allowed foundational dependencies.
- The generated canonical record set has 92 records across 15 kinds. A structured report and 22 bilingual static HTML pages build from those records.

## Actual local checks

| Gate | Result | Scope |
|---|---|---|
| `python scripts/clean_gate.py` | Passed all 14 steps on 2026-12-11; see ignored `artifacts/runs/clean-20261211T105255374086Z/execution.json` | Windows local public technical gate, with private cache present but unused by public checks. |
| `python scripts/clean_gate.py` after bilingual site update | Passed all 14 steps on 2026-12-11; see ignored `artifacts/runs/clean-20261211T113920291818Z/execution.json` | Windows local public technical gate, including bilingual site build/check and tests; private cache present but unused by public checks. |
| `python scripts/clean_gate.py` after reading-content update | Passed all 14 steps on 2026-12-11; see ignored `artifacts/runs/clean-20261211T121151584183Z/execution.json` | Windows local public technical gate, including 22-page site build/check, Lean and Z3 checks, tests, and release check. |
| `tw corpus verify --mode full` | Passed: three versions, 15 excerpts | This machine's private cached responses and extracted text only. |
| Prior hosted GitHub Actions and Pages | [Run 48775651931](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/48775651931) passed; both jobs succeeded for `31ec54b` | The current reading-content update requires a new hosted run after push. |

The same `scripts/clean_gate.py` script is the local and CI acceptance entry point. CI adds `--require-no-private-cache`. `uv sync --frozen` installs dependencies before the offline gate. Public proof logs replace the checkout path with `<checkout>`; unmodified process output remains in ignored local `*.raw.log` files.

## Review and publication boundaries

The user authorized publishing this repository and its review website. The original handoff PoC, design documents, ZIP, and research report are excluded from the public tree and retained privately. This public package contains no complete third-party agreement response.

The three cases remain draft model observations. Source-to-model interpretation is unreviewed, legal assessment is pending, and no company-defect finding is approved. A local public technical pass does not establish a whole-agreement or legal conclusion. The exact pre-public boundary review is recorded in `reports/public-boundary-audit.md`.
