# Session 10b (wave 6): Benchmark Questions, View Group B

Build run 664960458259955, mode edit, 2026-12-11. Status: pass.

## Scope

Plan 10 for view group B: the second half of `ontology-metric-views/metric_views/manifest.json` by name, which is `mv_marine_cargo_loss_ratio_participations`, `mv_marine_cargo_loss_ratio_policy_premium` and `mv_marine_cargo_loss_ratio_policy_results`. Only single-view questions. `expected_sql` was run read-only. No Git commands and no deploys.

## Context used

* The `ontology-tuning` skill could not be loaded by its UC id, so I used the fallback: `skills/ontology-tuning/SKILL.md` and `references/templates.md` from the SDK checkout `genie-build-waves-mbp/genie-ontology-modeled-knowledge-sdk`.
* The metric view YAML for the three views. I profiled their data values (currencies, statuses, years, clients, sample policy and claim ids) with read-only `MEASURE()` queries.
* `docs/registration/resolved_target.json` (catalog `crb_we_marine_uat`, schema `dev_ethan_lee_transform`) for rendering tokens.
* Following plan 10, I did not read agent instructions.

## Output

* `docs/tuning/benchmark/group_b.yml` has 52 questions, `b-001` to `b-052`. Each has a tokenized `MEASURE()` `expected_sql` and tags for type, view, measure and dimension, plus `kpi:` labels on the loss ratio, frequency and severity questions.
  * participations: 16 questions. policy_premium: 16. policy_results: 20.
  * Question types: breakdown 10, edge 6, filter 10, ratio 6, simple 3, synonym 10, time 7.
* `docs/tuning/benchmark/group_b_notes.md` lists every id with its statement state (all SUCCEEDED), row count and statement id. It also has the own-file coverage result and data notes that matter for grading.

## Checks

* `benchmark.load_questions` parses the file: 52 questions, ids unique.
* All 52 `expected_sql` statements were rendered and run on warehouse 5515d771ccfdc65c. All ended SUCCEEDED. Two `edge` questions (b-014, b-030) correctly return 0 rows.
* `benchmark.coverage` on the own file against the three group B views: every measure and dimension is tagged, each view has 12 or more questions, and there are no unknown names. Three set-level problems remain, and they are expected for a single-view file: total below 100, cross-view share 0%, and `cross_view` type unused. The wave gate checks the combined set.
* The committed YAML contains no literal catalog, schema or warehouse id.

## Decisions and notes

* Native-currency measures in participations and policy_premium are always grouped or filtered by `Currency Code`, so no answer sums across currencies.
* `Policy Count`, `Claim Count`, `Policy Number`, `Client Name`, `Underwriting Year` and similar names exist in more than one view. They are tagged unqualified, and coverage credits them to the question's own `view:` tag.
* In policy_premium, all data is USD, line share 100% and CARGO INTERNATIONAL, so those breakdowns return a single row.

## For other sessions

* 10c: when the run started, `docs/tuning/benchmark/` held only group B. The combined set needs at least 25% cross-view questions. With group B at 52 plus group A, size `cross_view.yml` so that the cross-view count is at least one third of the single-view count.
* No requests to other sessions or the owner.
