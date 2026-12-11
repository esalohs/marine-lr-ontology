# Session 14 (wave 10): Tuning Iteration 3 (MV-First)

Build run 664960458259955, mode edit + allow_execute + allow_deploy, branch `genie-build-marine_lr` (repos.get confirmed). First run (continuation 0, no earlier 14 status file). No Git commands were run.

## Context read
waves.json session 14, plan 12, PROJECT_MEMORY.md, sdk_config.json, session 13 summary, tuning_plan_03.md, iterations/02.md. The `ontology-tuning` skill was read from the SDK checkout fallback (the UC skill id could not be loaded). SDK wheel 0.1.2 installed from the sdk_wheels volume.

## Work
1. Applied plan 03 actions 1-3 (metric view YAML):
   * policy_results: removed synonym `gross incurred` from `Incurred Loss USD` and `gross premium` from `Gross Written Premium USD` (step 2).
   * data_quality: `Assertion Count` synonyms checks run / number of checks / reconciliation checks, plus a comment (step 2).
   * participations: `Broker Claim Number` comment says to join to claim financials on Broker Claim Number only (step 1).
2. `mv_yaml validate` rc 0 (0 errors, 11 pre-existing MV004 warnings). `build_manifest` equals manifest.json (not rewritten).
3. ontology-metric-views: `bundle validate --strict` OK; `bundle deploy --target dev` (0 changed, 3 unchanged, source-linked); `bundle run register_metric_views --target dev`: run 861317783323127 (job 564324695717421) SUCCESS 20:05:36Z-20:08:34Z, smoke 6/6, cardinality 0 failed. `DESCRIBE TABLE EXTENDED ... AS JSON` on the dev schema `dev_ethan_lee_transform` shows the new synonyms and comments, and the removed synonyms are gone ("gross incurred" remains only in the `Loss Ratio` comment).
4. Action 4 pre-check: x-022 asked once after registration still answered with USD premium from policy_results, so the step 9 instruction (exhaustion record in plan 03) was added to the agent's text instructions. `geniespace.main(render ... --check)` rc 0 (6 identifiers resolve); `validate_space` [] for source and rendered.
5. ontology-genie-agents: `bundle validate --strict` OK; `bundle deploy --target dev` updated the space (update_time 20:11:20Z, instruction present, 142 benchmarks).
6. Eval: `benchmark.run_eval(questions=qs)` run `01f1f59f16601f4e92b2d9d5d4e18e47`, started 20:11:44Z (after the build run, the registration and the deploy), 142/142 scored.
   * Tuning: 85/110 (77.3%, +0.0 pp). Holdout: 25/32 (78.1%; numbers only).
7. Appended `iteration_03` to accuracy_history.json. Wrote iterations/03.md with `write_iteration_md`, plus delta, defect and method sections. Marked plan 03 APPLIED with an outcome for each of the 4 actions (0 planned). Wrote tuning_plan_04.md. A script check found all 25 tuning failures cited in plan 04 and no holdout id in plan 03, plan 04 or iterations/03.md.
8. `benchmark.asymptote`: not reached (3 plans applied; last deltas 7.27, 0.0 pp; holdout gap 0.0 pp). Plan 04 is required.

## Results vs iteration 2 (tuning split)
* Fixed: a-039, x-022 (targeted); x-006, x-039 (defects, by variance).
* Regressed: x-003 (GA incurred summed across currencies; plan 04 action 2), a-032 and x-030 (reclassified as defects), x-041 (deferred broker office).
* Still failing although targeted: a-031 (deferred to owner), b-022 (now equivalent SQL; reclassified as a defect), x-018 (plan 04 action 1).

## Issue found
`run_eval` returns `Result.split=None` for every result. Before splits were attached from `assign_splits`, `write_iteration_md` wrote an empty tuning-failure table. The splits were attached and the file regenerated. SDK fix suggestion: have `run_eval` (or `write_iteration_md`) set the split from `assign_splits`.

## Checks
| Check | Result |
|---|---|
| mv_yaml validate | pass: rc 0, 0 errors |
| manifest.json matches build_manifest | pass |
| bundle validate --strict (ontology-metric-views, dev) | pass |
| bundle deploy (ontology-metric-views, dev) | pass |
| register_metric_views after YAML change | pass: run 861317783323127 SUCCESS, started 20:05:36Z after the edits |
| geniespace render --check + validate_space | pass |
| bundle validate --strict (ontology-genie-agents, dev) | pass |
| bundle deploy (ontology-genie-agents, dev) | pass |
| iteration_03 | pass: plan 03 APPLIED; iterations/03.md; history entry from eval started 20:11:44Z |
| next_plan | pass: tuning_plan_04.md written (asymptote not reached) |
| mv_first | pass: agent changes since baseline are example SQL 75a541c8 (x-002/x-016, records in plan 02) and the x-022 instruction (record in plan 03) |

## For session 15 (iteration 4)
* Apply plan 04 (2 step 1 comments). Pass `questions=qs` to `run_eval` and attach splits before `write_iteration_md`.

## Requests
* Owner (normal): confirm "broker office" = `Client Name` (x-010, x-041, x-043); consider reclassifying a-031 as a defect; review the 19 benchmark defects (b-022, a-032 and x-030 were added this iteration).
