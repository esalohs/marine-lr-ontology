# Session 10c (wave 6): Benchmark Questions, Cross-View

Build run 664960458259955, mode edit + allow_execute, branch `genie-build-marine_lr` (repos.get: head 60cf0cb05ea3). No Git commands. First run (no earlier 10c status file).

## Context read
waves.json session 10c, plan 10, PROJECT_MEMORY.md, sdk_config.json, session 09 summary, metric view manifest + the 6 metric view YAMLs, resolved_target.json. The `ontology-tuning` skill was read from the SDK checkout fallback (`skills/ontology-tuning/SKILL.md`) because the UC skill id was not found by the skill loader. Agent instructions were not read (plan 10).

## Work
1. Installed SDK wheel 0.1.2 from the sdk_wheels volume; used `benchmark.load_questions` / `load_question_set` / `coverage`.
2. Confirmed the 6 metric views are registered in `crb_we_marine_uat.dev_ethan_lee_transform` and probed shared keys (Policy Number overlap 209 policies between policy_premium and claim_lines; Broker Claim Number overlap 223 claims between participations and claims_financials).
3. Wrote `docs/tuning/benchmark/cross_view.yml`: 44 questions (`x-001`..`x-044`), all `type:cross_view`, each over 2-3 metric views. Expected SQL joins per-view `MEASURE()` CTEs on shared keys, tokenized with `${target_catalog}.${target_schema}`. Measure/dimension tags qualified with the view name where a name is shared but not used in every view of the question.
4. Ran every expected_sql from the written file read-only on warehouse 5515d771ccfdc65c: 44/44 SUCCEEDED (statement ids in `cross_view_notes.md`). Checked the written file matches the authored set (ids, questions, SQL, tags) and contains no literal catalog/schema.
5. Wrote `docs/tuning/benchmark/cross_view_notes.md`.

## Decisions
* `mv_marine_cargo_loss_ratio_data_quality` is left out of cross-view questions: it has no business key shared with the other views. 10a/10b cover it (13 questions in the combined set).
* x-028 was changed from a 100% to a 50% loss ratio threshold because the 100% version returned no rows.

## Checks
| Check | Result |
|---|---|
| expected_sql runs (44/44 SUCCEEDED) | pass |
| benchmark.coverage on cross_view.yml alone | 44 questions, all cross-view; set-level problems expected (total < 100, data_quality 0, other types unused); all measures/dimensions of the 5 business views tagged |
| benchmark.coverage on combined set (snapshot, read-only) | 142 questions, cross-view share 0.31, no problems |

## Requests
None. For session 11: cross-view questions intentionally return native-currency amounts grouped by currency; x-012 has a zero answer (no litigated claims).
