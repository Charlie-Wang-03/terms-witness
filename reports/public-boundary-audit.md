# Public delivery boundary audit

Reviewed 2026-12-11 for the single-commit public package. This is a file and scope check for repository and review-site publication; it is not semantic or legal approval of a company finding.

| Boundary | Result |
|---|---|
| Handoff materials | The original PoC, design documents, delivery manifest and validator, start prompt, research report, and ZIP were moved to a private local archive. The prior local Git history is preserved in a verified private bundle. None belongs in the initial public commit. |
| Third-party agreements | The full raw responses and extracted text are in ignored `.cache/sources/`. Tracked records contain only 15 selected short excerpts, locators, source URLs, and hashes; no complete response is in the candidate tree. |
| Local identifiers | The candidate text scan found no workstation path or username. Lean's public attestation substitutes `<checkout>` for the working directory, records `cwd` as `.`, and retains unmodified process output only in ignored local logs. |
| Credentials and size | The candidate scan found no common private-key, GitHub token, AWS key ID, or OpenAI-style token marker. None of the 158 candidate files exceeded 500 kB. This pattern scan is limited and must be repeated against the exact committed tree. |
| Evidence and claims | The local public gate passed all 14 steps in `artifacts/runs/clean-20261211T105255374086Z/execution.json`. The full cache check passed locally for three versions and 15 excerpts. The three cases are draft model observations; semantic review and legal assessment remain pending. No company-defect finding is approved. |
| Publication authority | The user explicitly authorized a public repository, push, and GitHub Pages site. That authorization covers this scoped package and the review website, not a positive legal or company-defect claim. |

Before the first push, check the exact initial commit for local paths, credentials, excluded materials, blob sizes, and a single-parentless history. After the push, verify the remote SHA, public visibility, hosted CI, and Pages deployment separately. An offline local gate cannot attest to those later events.

## Bilingual site update — 2026-12-11

This is a fresh boundary review for the authorized website deployment. The candidate changes are the site generator, its new `web/` presentation files, a focused publication test, README, STATUS, and this audit record. No source record, Lean model, proof registry, agreement response, or CI workflow changes in this update.

| Check | Current result |
|---|---|
| Public content | The generated site has 20 HTML pages and two local assets. Both languages render the same 15 official English short excerpts from the existing source records; Chinese explanations are separate project-authored, non-official presentation text. The three cases retain draft, unreviewed, and no legal-assessment labels. |
| Rights and privacy | No code, illustration, logo, or other asset from the lean-cn-law reference project was copied. The staged candidate contains no handoff PoC or design document. Complete third-party responses remain in ignored `.cache/sources/`; generated `site/`, run logs, and browser previews are also ignored. |
| File and history scan | The precommit candidate had seven changed source/documentation files; this audit adds the eighth. `git rev-list --objects --all` showed no handoff, private cache, generated site, or run artifact path in the existing one-commit history. Pattern scans of the candidate found no local workstation path, private-key marker, or common token prefix; the only `.cache/sources/` occurrence was a README boundary explanation. New files are at most 25 kB. This is a scoped pattern review, not a guarantee about arbitrary secret formats. |
| Technical gate | `python scripts/clean_gate.py` passed all 14 steps after the final site and test changes; local log: `artifacts/runs/clean-20261211T113920291818Z/execution.json`. This is a public technical check, with the private cache present but unused. CI will rerun the no-private-cache variant after push. |
| Publication decision | The user explicitly authorized implementation and deployment of this site update. This does not approve the three case observations as company-defect findings or legal conclusions. Verify the exact staged tree, remote SHA, CI, and Pages before reporting deployment complete. |

## Reader-content update — 2026-12-11

The user authorized the four prioritized website reading improvements and the prior site deployment authorization remains in scope. This review covers the new beginner guide, richer bilingual case explanations and comparisons, visible source-to-witness paths, generator and presentation files, tests, and documentation.

| Boundary | Result before push |
|---|---|
| Source and claims | No `data/`, Lean model, source-version, proof-registry, or CI file changes. The generated 22 HTML pages reuse the same 15 selected official English short excerpts; the new prose is labeled as project-authored interpretation. Three cases remain draft and unreviewed, with no legal or company-defect conclusion. The three comparison examples were checked against the repository's independent evaluator and the corresponding Lean model definitions. |
| Third-party material | No reference-site code, illustration, brand asset, or other media was added. Complete agreement responses remain in ignored `.cache/sources/`; `site/`, run logs, and browser screenshots are ignored. New `web/editorial.json` is authored for this project and contains no copied full agreement passage. |
| Candidate and history | The pre-audit staged candidate changed seven project files; this audit adds the eighth. `git rev-list --objects --all` showed no handoff PoC, design document, private cache, generated site, or run artifact in existing history. Scans of staged tracked text and generated site files found no workstation path, private-key marker, or common token prefix. The new editorial file is 25,199 bytes. |
| Technical check | `python scripts/clean_gate.py` passed all 14 steps in `artifacts/runs/clean-20261211T121151584183Z/execution.json`, including 22-page site build/check and tests. CI must independently rerun the no-private-cache gate after push; Pages must then be checked over HTTPS. |

## Maintenance candidate — 2026-12-11

This fresh audit covers local commit `4c07517` on `maintenance/publication-boundary` and this audit note. The remote `main` remains at `eb3edfc`; no push or Pages deployment is part of this audit.

| Boundary | Current result |
|---|---|
| Candidate and history | The working tree was clean before this note. The four reachable commits contained 163 tracked files and 194 distinct blobs. No reachable path matched the excluded handoff, PoC, private cache, generated site, run-log, ZIP, or credential-file names. The largest blob was 114,204 bytes; none exceeded 500 kB. A pattern scan of those blobs found no common private-key, GitHub/OpenAI/AWS token, or Windows home-path marker. This is a defined-pattern scan, not proof that no possible secret exists. |
| Ignored local materials | `.cache/`, `.venv/`, `.lake/`, generated `site/`, `artifacts/runs/`, and `reports/release-candidate.json` remain ignored and outside Git history. The full official responses stay in `.cache/sources/`. |
| Third-party rights and source scope | The candidate does not change `data/sources/`, `data/versions/`, `web/editorial.json`, `assets/readme/workflow.svg`, the Lean models, or the proof registry. The public tree still has 15 selected short official excerpts (454 characters total; longest 58), not complete agreement responses. The existing third-party notice and separate report license remain applicable. |
| Claims and presentation | All three findings remain draft, semantically unreviewed, legally unassessed, and marked as making no actual company-defect claim. The generated English and Chinese case pages retain their review limitations; the Chinese site identifies its explanation as non-official. The candidate adds no approved finding or legal conclusion. |
| Technical checks | `python scripts/clean_gate.py` passed all 14 steps, including 23 tests, for the committed candidate in `artifacts/runs/clean-20261211T132126622312Z/execution.json`. Local full-cache verification passed for three versions and 15 excerpts. These checks do not replace independent source-to-model semantic review. |
| Delivery control | GitHub reports the repository as Public and Pages as workflow-built. The candidate workflow verifies pushes and PRs, but uploads and deploys Pages only on a manually dispatched run from `main`. The user subsequently approved pushing and deploying this scoped candidate. Remote SHA, hosted CI, and Pages must still be checked after those actions. |

Boundary outcome: the scoped code and website candidate has no identified privacy, rights, or claim-boundary blocker in the checks above. The user approved publication of this candidate after the audit; this does not approve any draft observation as an actual company-defect or legal finding. Repeat the audit if candidate files or history change before delivery.

## China platform research and bilingual pages — 2026-12-12

This fresh review covers the feature branch based on `698f141`, its China platform research commit `365506c`, and the accompanying bilingual site candidate. The user explicitly authorized this push and Pages deployment. The research remains outside the production finding registry and is presented as an unreviewed draft, not an approved company-defect or legal finding.

| Boundary | Current result |
|---|---|
| Official sources and rights | The private cache holds three official HTML responses, separately hashed from extracted text. The candidate tracks 12 short Chinese excerpts and locators: Taobao 87 characters across five excerpts, WeChat 68 across three, and Douyin 73 across four. The longest excerpt is 39 characters. No complete agreement response or extracted full text is in Git. `THIRD_PARTY_NOTICES.md` names the three additional owners' materials; the project does not assert redistribution rights for full responses. |
| Claims and language | The generated site has 30 HTML pages and two local assets, including a bilingual China research overview and three bilingual detail pairs. Both languages label these pages research drafts and state that source-to-model semantic review is pending. The official Chinese excerpts remain unchanged in both languages; English explanations are project-authored and not official translations. The pages do not claim company defects, violations, actual account recovery, or disclosure of nonpublic content. |
| Candidate and history | Before this audit note, the candidate had 170 tracked or new non-ignored files; the largest was 114,204 bytes. A defined-pattern scan of those files and all generated site files found no Windows or Unix home path, private-key marker, common GitHub/OpenAI token marker, or AWS key ID. The 286 reachable Git objects contained no private cache, generated site, handoff PoC, ZIP, or key-file path. Existing `artifacts/attestations/` logs are intentional public proof attestations, not private run logs. |
| Ignored materials | `.cache/sources/`, `site/`, and `artifacts/runs/` remain ignored. `git check-ignore` confirmed the three new full responses, generated site, and current local run log are excluded. |
| Technical check | `python scripts/clean_gate.py` passed all 15 steps, including 23 tests, the original 26 registered declarations, and the China research check, in `artifacts/runs/clean-20261212T045936573649Z/execution.json`. The China full-source check had passed locally on 2026-12-11. CI must separately run `--require-no-private-cache` after push. |
| Delivery control | GitHub account `Charlie-Wang-03` is active; repository visibility is Public and remote `main` is `698f141` before this candidate. Pages upload/deploy requires manual `workflow_dispatch` from `main`. Verify the exact staged tree, remote SHA, hosted CI, deployed Pages URLs, and review labels after delivery. |

Outcome: no identified privacy, short-quotation, or draft-claim boundary blocker for this candidate. This is a scoped publication audit; independent semantic review and any needed professional legal review remain outstanding before a positive company-defect claim.

## Unified case presentation — 2026-12-13

The user explicitly authorized pushing and deploying this presentation change. The candidate combines the existing six draft cases in the bilingual home and case lists, corrects the case return link, and retains existing research pages for compatibility. No source records, excerpts, model semantics, proof registries, or third-party assets were changed; the cases remain unreviewed draft observations and do not assert company defects or legal violations.

The public gate passed all 15 steps in `artifacts/runs/clean-20261213T030118216941Z/execution.json`. A scan of 170 tracked files and generated site files found no defined private-key, common token, AWS key ID, or Windows user-path pattern; the largest tracked file is 114,204 bytes. A scan of 223 historical Git blobs found no defined credential patterns, and reachable paths contained no private cache, generated site, run logs, ZIP, PEM, P12, or key files. These pattern checks are limited, not a guarantee that all sensitive information has been detected. The full source cache, generated site, and run logs remain ignored; no untracked files were reported.

This review covers the current scoped candidate. Hosted CI and Pages must be verified against its actual commit after publication. Independent semantic and legal review remain outstanding.
