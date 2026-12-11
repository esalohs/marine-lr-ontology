# Session 15 (wave 11): Tuning Iteration 4 (Conditional, MV-First)

Build run 664960458259955, mode edit + allow_execute + allow_deploy, branch `genie-build-marine_lr` (repos.get confirmed). First run (continuation 0, no earlier 15 status file). No Git commands were run.

## Context read
waves.json session 15, plan 12, PROJECT_MEMORY.md, sdk_config.json, session 14 summary, tuning_plan_04.md, iterations/03.md, accuracy_history.json, docs/deployment/deployment_results.md, docs/registration/resolved_target.json. The `ontology-tuning` skill was read from the SDK checkout fallback (the UC skill id could not be loaded). SDK wheel 0.1.2 installed from the sdk_wheels volume.

## Work
1. Asymptote pre-check: `benchmark.asymptote` over 4 entries returned reached=False (last deltas 7.27, 0.0 pp), so the full iteration was required.
2. Applied plan 04 (both step 1 comments):
   * participations `Currency Code`: participation currency can differ from the claim currency; never a join key to claim financials (join on Broker Claim Number only).
   * claim_lines `General Average Incurred Amount`: native currency amount, always group or filter by Currency Code, never sum across currencies.
3. `mv_yaml validate` rc 0 (6 files, 0 errors, 11 pre-existing MV004 warnings). `build_manifest` equals manifest.json (not rewritten).
4. ontology-metric-views: `bundle validate --strict` OK; `bundle deploy --target dev` (0 changed, 3 unchanged, source-linked); `bundle run register_metric_views --target dev`: run 1125041544013678 (job 564324695717421) SUCCESS 20:54:03Z-20:56:58Z, smoke 6/6 passed, cardinality 2 checked / 0 failed. `DESCRIBE TABLE EXTENDED ... AS JSON` in `dev_ethan_lee_transform` shows both new comments.
5. No agent change planned or made, so ontology-genie-agents was not redeployed (`bundle validate --strict` OK).
6. Eval: `benchmark.run_eval(space_id, ws, questions=qs)` on space 01f1f584467310f091d375d1d1c38bdb, run `01f1f5a57e511d43a261510e2abefeb0`, started 20:57:35Z (after the build run, the edits and the registration), 142/142 results. Splits attached from `assign_splits` (110 tuning / 32 holdout).
   * Tuning: 86/110 (78.2%, +0.9 pp). Holdout: 26/32 (81.25%; numbers only).
7. Appended `iteration_04` to accuracy_history.json; wrote iterations/04.md with `write_iteration_md` plus delta, convergence, defect and method sections; marked plan 04 APPLIED with outcomes for both actions.
8. `benchmark.asymptote` after the append: reached=True (fix_iterations 4, last deltas [0.0, 0.9091] pp, holdout gap 0.0 pp). Per plan 12, tuning_plan_05.md is not written.

## Results vs iteration 3 (tuning split)
* Fixed: x-018, x-003 (targeted); a-032, x-025, x-030 (defects, by variance).
* Regressed: a-046, x-021, x-028 (classified as benchmark defects), x-019 (Join issue: claim lines to claim financials should also join on Currency Code; possible side effect of action 1).
* 24 tuning failures: 19 benchmark defects, 4 deferred Ambiguity (x-010, x-041, x-043, a-031), 1 Join issue (x-019).

## Checks
| Check | Result |
|---|---|
| mv_yaml validate | pass: rc 0, 0 errors |
| manifest.json matches build_manifest | pass |
| bundle validate --strict (ontology-metric-views, dev) | pass |
| bundle deploy (ontology-metric-views, dev) | pass |
| register_metric_views after YAML change | pass: run 1125041544013678 SUCCESS, started 20:54:03Z after the edits |
| bundle validate --strict (ontology-genie-agents, dev) | pass |
| iteration_04 | pass: plan 04 APPLIED; iterations/04.md; history entry from eval started 20:57:35Z; asymptote reached, no plan 05 |
| mv_first | pass: no agent change this iteration; earlier agent changes have exhaustion records (x-002/x-016 in plan 02, x-022 in plan 03) |
| failure table holdout-blind | pass: ids equal the 24 scored tuning failures, no holdout id |

## For sessions 16-17
* Asymptote reached at iteration 4: record 'converged at iteration 4' with the asymptote output and change nothing else. Session 17 also writes tuning_summary.md.

## Requests
* Owner (normal): confirm "broker office" = `Client Name` (x-010, x-041, x-043); consider reclassifying a-031; review the benchmark defects (x-021, x-028, a-046 added this iteration); if tuning resumes, a step 1 comment on claim_lines `Currency Code` for x-019.
* SDK (normal): `run_eval` still returns `split=None`; set it from `assign_splits`.
