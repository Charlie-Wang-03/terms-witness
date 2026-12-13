# Contributing

TermsWitness accepts corrections to sources, structured interpretations, models, proofs, tests, and documentation. Please keep each change tied to a specific agreement version and a reproducible check.

1. Read [README.md](README.md), [STATUS.md](STATUS.md), and [AGENTS.md](AGENTS.md). Confirm your working tree before editing.
2. Change the authoritative source in `data/`, `TermsWitness/Models/`, or `TermsWitness/Core/`. Regenerate derived records and artifacts with the project scripts; do not hand-edit generated Lean declarations, SMT results, or report indexes.
   The historical `build_registry.py`, `seed_ir.py`, and `seed_observations.py` scripts can replace reviewed records and require `--replace-reviewed-data`; they are not routine regeneration commands.
3. Record the source URL, observation time, applicable product and jurisdiction, exact excerpt locator, assumptions, exceptions, and any unknown facts. Keep raw responses in the ignored `.cache/sources/` directory.
4. For a model change, include a satisfiable domain example and relevant boundary or negative case. Treat Z3 SAT as a candidate until Python replay and Lean checking pass. Check actual Lean axiom dependencies.
5. Run `uv sync --frozen`, then `python scripts/clean_gate.py --require-no-private-cache` in a clean checkout. The normal local entry point is `python scripts/clean_gate.py` when a private source cache is present. Share the relative run log path and any failing step.

Proof validity, source interpretation, legal assessment, and permission to publish a company finding are separate review decisions. Draft observations must retain their scope and limitations. Contributors should not submit full third-party agreement responses or unpublished handoff material to Git.

## Extending the research

Start with a specific question and the clauses that could change the answer. The initial cases are examples. The checks follow identifiers and evidence links as collections grow.

- **US registry.** Record the official domain in `data/companies/` and the reviewed URL and scope in `data/agreements/`. Review each capture's dates independently. Bind the model's `domain_condition_id` and `domain_witness` in `models/registry.json`. Register its Lean declarations, audit, property and evidence. Add executable search, independent replay and Lean checks for new queries. Use `uv run tw generate` to refresh derived records. Recheck affected evidence before updating its fingerprint.
- **China research.** In `research/china-platforms/evidence.json`, give each question its own case ID and link its version, passage IDs, Lean module and query IDs. Cases may reuse a version or module. Check new official hosts in `src/termswitness/china.py` and add new searches and replay rules in `research/china-platforms/check.py`. Keep the module's theorem audits alongside the proofs.
- **Bilingual pages.** Add source names and translations in `web/locale.json`. Use `web/editorial.json` for registry articles and `web/china_research.json` for China research. Use as many explanatory steps as needed. A comparison is optional. When present, give each row one cell per header and optionally select a zero-based `highlight_row`. Check the generated case and source links in both languages.

- **Company studies and thematic reports.** The question and rule links come from `research/phase2/`. Keep the full Chinese research notes under their question headings in its README. Use `web/features.json` for company journeys, clause comparisons, topic assignments and reader stories. Map each question to one report, either as an in-depth section or a related short note. Company studies reference those same IDs. Keep translations and bilingual rule summaries in `web/study.json`. After `uv run tw site build`, check both languages from the company and topic directories. The generated pages in `site/` are local outputs.

The common gate checks the original collections and the thematic study. `uv run tw coverage` reports combined counts for the two original collections, per-collection counts under `by_collection` and registry-specific evidence under `registry_details`. Only reviewed, explicitly approved company claims qualify for the approved findings page.
