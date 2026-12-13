# TermsWitness status

Updated 2026-12-13. This file separates local checks from hosted results; the remote commit and Pages state must be verified after each publication.

## Case presentation integration (2026-12-13)

Starting point: clean `main` worktree. The user authorized combining the China platform research with the existing international cases in the site presentation. The bilingual home and cases pages now present all six draft cases in one list; the former China overview URL remains available. The records, evidence, and review states remain separate. `python scripts/clean_gate.py` passed all 15 steps in `artifacts/runs/clean-20261213T025928080186Z/execution.json` after a sandbox run failed at the Windows CLI launcher (`uv trampoline failed to canonicalize script path`) in `artifacts/runs/clean-20261213T025914717978Z/execution.json`. The passing run used the normal Windows user context and an ignored project-local uv cache. The user subsequently authorized push and deployment. After correcting the detail-page return link, the local public gate passed all 15 steps again in `artifacts/runs/clean-20261213T030118216941Z/execution.json`. Full-source verification and semantic or legal review were not reassessed. Commit `8623ee369a0feaf4c3bdc5c4a09d794b6ba740ee` was pushed with matching local, remote-tracking, and remote branch SHAs. The [push verification](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/49059454605) and [manual Pages deployment](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/49059467368) succeeded for that commit. All 30 HTML pages and two assets returned HTTP 200 with bytes matching the locally generated site. This documentation update does not change the deployed website.

## Hosted China research publication (2026-12-12)

The user authorized pushing and deploying the Taobao, WeChat, and Douyin work. Commit `4a41084` was pushed to remote `main`; local HEAD, remote-tracking ref, and remote SHA agreed. The [push CI run](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/48934068769) passed the no-private-cache gate. The [manually dispatched Pages run](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/48934183009) passed verification and deployment for that same commit. All 30 HTML pages and two assets returned HTTP 200 over HTTPS with byte hashes matching the locally generated files, including the bilingual China overview and six detail pages. The new pages display unreviewed research drafts, with official short Chinese excerpts unchanged and project-authored English explanations. They do not assert company defects, legal violations, or actual nonpublic-content disclosure. The China models remain outside the production finding registry. The final local gate passed all 15 steps in `artifacts/runs/clean-20261212T050149716173Z/execution.json`; the pre-public boundary review is in `reports/public-boundary-audit.md`. A later documentation-only status commit requires separate SHA and hosted verification; no semantic or legal approval is implied by deployment.

## China platform terms research (local draft)

Starting point: clean `maintenance/publication-boundary` branch on 2026-12-11. The user authorized new research and formalization for mainland adult personal users of Taobao, WeChat, and Douyin; remote publication was authorized separately on 2026-12-12. Work began on `research/china-platform-terms`. Three official HTML responses are in the ignored, content-addressed private source cache; `research/china-platforms/evidence.json` records separate raw and normalized hashes plus 12 short located excerpts. The WeChat page does not label a version date in the captured text, so its effective and updated dates remain unknown. The three bounded models cover Taobao account-recovery reach, WeChat device-license interpretation, and Douyin nonpublic-content grant interpretation. The final local full-source research check passed five Z3 queries (four SAT, one UNSAT), independent SAT replay, and nine Lean declarations with permitted axiom dependencies in `artifacts/runs/china-platforms-20261211T144524371542Z/execution.json`. The unified public gate passed all 15 steps in `artifacts/runs/clean-20261211T144533005385Z/execution.json`. The no-private-cache variant was not run in that checkout because the ignored full responses were present; hosted CI later passed it. No new semantic, legal, or company-defect conclusion is approved. Next: independent source-to-model semantic review before any positive company-defect finding.

## Hosted maintenance publication

Maintenance commit `48551a6` reached remote `main` with matching local, tracking, and remote SHAs. The [push verification run](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/48801939842) passed its no-private-cache gate and skipped Pages deployment as intended. The [manually dispatched run](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/48802127505) passed both verification and Pages deployment for the same commit. All 22 generated HTML pages and two assets returned HTTP 200; the Chinese home page exposed the new localized navigation labels. This is a technical and delivery result, not independent semantic or legal approval of the three draft observations. Later commits require their own remote and hosted checks.

## Repository-wide maintenance audit

Starting point: clean `main` at `eb3edfc` on 2026-12-11. The user authorized a repository-wide review and local fixes. The baseline public gate passed all 14 steps in `artifacts/runs/clean-20261211T122444124684Z/execution.json`. The audit then fixed canonical reference kind checking, expanded the forbidden Lean construct scan to every project Lean source, rejected stale files in the generated site, completed Chinese navigation labels, and made the WSL helper run the target checkout's own gate, including Git worktrees. Only the three derived finding fingerprints and their canonical/report projections changed in `data/` and `reports/`; source excerpts, model semantics, and review states did not change.

After these changes, `python scripts/clean_gate.py` passed all 14 steps in `artifacts/runs/clean-20261211T123142168247Z/execution.json`; `uv run --frozen --offline tw corpus verify --mode full` passed locally for three cached versions and 15 excerpts; and `wsl.exe bash -n` passed for the WSL helper. The maintenance changes were committed locally at `4c07517`. A fresh boundary audit of that candidate is recorded in `reports/public-boundary-audit.md`; the user subsequently approved pushing and deploying this scoped candidate. Hosted results require separate verification.

Decision on the remaining maintenance items (2026-12-11): pushes and PRs retain the shared technical CI gate; Pages upload and deploy now require a manual `workflow_dispatch` on `main`, leaving a deliberate step for the fresh pre-public boundary audit. The three historical writers that can replace reviewed records (`build_registry.py`, `seed_ir.py`, `seed_observations.py`) now require `--replace-reviewed-data`; `seed_clauses.py` already refuses to replace a differing record. `release-check --local` keeps its independent candidate log despite repeating checks (6.47 seconds in the earlier run). The two Pages Actions retain their `@v4` references until a dependency-maintenance pass; version-style uniformity alone does not justify changing the working publishing path. The fresh local public gate passed all 14 steps, including 23 tests, in `artifacts/runs/clean-20261211T132126622312Z/execution.json`. Remote publication had not occurred at the time of these local checks.

## Prior reading-content update (deployed)

Starting point: clean `main` at `31ec54b`. The reading update added question-led case openings, comparisons, a bilingual beginner guide, and a visible source-to-witness path in 22 generated HTML pages. The local public gate and pre-public boundary audit passed. Commit `eb3edfc` was pushed; [run 48780455230](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/48780455230) completed both verify and deploy successfully. The three draft observations and review states remained unchanged.

## Prior website update (deployed)

Starting point: clean `main` at `6030e5e`, with seven generated HTML pages. The bilingual redesign initially generated 20 pages and two local assets from the same records, with a public and technical path, three standalone case pages, mobile navigation, contents navigation, reading progress, theme memory, and filtering of 15 excerpts. The local public gate and pre-public boundary audit passed before deployment. The subsequent reading update above expanded the site to 22 pages.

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
| Prior hosted GitHub Actions and Pages | [Run 48780455230](https://github.com/Charlie-Wang-03/terms-witness/actions/runs/48780455230) passed; verify and deploy succeeded for `eb3edfc` | This is the preceding hosted result, not evidence for the maintenance candidate. |

The same `scripts/clean_gate.py` script is the local and CI acceptance entry point. CI adds `--require-no-private-cache`. `uv sync --frozen` installs dependencies before the offline gate. Public proof logs replace the checkout path with `<checkout>`; unmodified process output remains in ignored local `*.raw.log` files.

## Review and publication boundaries

The user authorized publishing this repository and its review website. The original handoff PoC, design documents, ZIP, and research report are excluded from the public tree and retained privately. This public package contains no complete third-party agreement response.

The three cases remain draft model observations. Source-to-model interpretation is unreviewed, legal assessment is pending, and no company-defect finding is approved. A local public technical pass does not establish a whole-agreement or legal conclusion. The exact pre-public boundary review is recorded in `reports/public-boundary-audit.md`.
