# Session 10a (wave 6): Benchmark Questions, View Group A

Build run 664960458259955, mode edit + allow_execute, status **pass**. Fresh run (no earlier 10a status file). No Git commands; no deploys; read-only SQL only.

## Context read
* waves.json session 10a, plan `plans/10_benchmark_authoring.md`, PROJECT_MEMORY.md, sdk_config.json, session 09 summary (dependency), session 06 summary, `docs/registration/resolved_target.json`.
* Branch check: `.git/HEAD` of the build root is `ref: refs/heads/genie-build-marine_lr` (hybrid workflow).
* Skill `ontology-tuning`: the UC skill id was not loadable from this session's skill list, so `skills/ontology-tuning/SKILL.md` and `references/templates.md` were read from the SDK checkout (`genie-build-waves-mbp/genie-ontology-modeled-knowledge-sdk`).
* SDK wheel 0.1.2 installed from the `sdk_wheels` volume; module constants match the skill table (MIN_PER_VIEW 12, 100-498, cross-view 0.25, 8 types).
* Agent sample questions read only to avoid their wording (no instructions read).

## Work
* View group A = first half of manifest.json by name: `mv_marine_cargo_loss_ratio_claim_lines`, `mv_marine_cargo_loss_ratio_claims_financials`, `mv_marine_cargo_loss_ratio_data_quality`.
* Profiled the three views (currencies, statuses, years, test categories/scenarios) to pick grounded filter values.
* Wrote `docs/tuning/benchmark/group_a.yml`: 46 single-view questions `a-001`..`a-046` (16 / 17 / 13 per view), tokenized `${target_catalog}.${target_schema}`, qualified `measure:`/`dimension:` tags, 7 types (no cross_view; 10c owns it).
* Ran every expected_sql (rendered to crb_we_marine_uat.dev_ethan_lee_transform) on warehouse 5515d771ccfdc65c via the Statement Execution API: 46/46 SUCCEEDED, re-run from the written file. Per-id states in `docs/tuning/benchmark/group_a_notes.md`.
* `benchmark.coverage` on the file: no problems for group A views (every measure and dimension tagged, each view >= 12). File-local problems remaining are other sessions' scope (total < 100, group B views at 0, cross-view 0%).

## Problems and decisions
* a-046 first used `MEASURE(Pass Rate)` with a filter that matches no rows and FAILED with `DIVIDE_BY_ZERO` (the measure uses plain `/`). Rewrote with `TRY_DIVIDE` over the count measures. Root cause is in the data_quality metric view (session 05's path): recommend `TRY_DIVIDE` in `Pass Rate` during tuning.
* Recoveries are 0 in the data, so gross = net incurred; single valuation date and single test run limit time variation.

## Checks
| Check | Result |
|---|---|
| expected_sql runs (46) | pass: 46/46 SUCCEEDED |
| benchmark.coverage, group A views | pass: no group A problems |
| benchmark.load_questions parses file | pass: 46 questions |

## Requests
* Owner / tuning (normal): make `Pass Rate` in `mv_marine_cargo_loss_ratio_data_quality.yml` use `TRY_DIVIDE` so empty slices return NULL instead of failing.

## Files
* `docs/tuning/benchmark/group_a.yml`, `docs/tuning/benchmark/group_a_notes.md`
