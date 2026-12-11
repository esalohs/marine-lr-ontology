# Session 12 (wave 8): Tuning Iteration 1 (MV-First)

Build run 664960458259955, mode edit + allow_execute + allow_deploy, branch `genie-build-marine_lr` (repos.get: head 3cb9d74). This is the first run of the session (continuation 0, no earlier 12 status file). No Git commands were run.

## Context read
waves.json session 12, plan 12, PROJECT_MEMORY.md, sdk_config.json, the session 11 summary and status, tuning_plan_01.md, accuracy_history.json, iterations/00_baseline.md. The `ontology-tuning` skill was read from the SDK checkout fallback (`skills/ontology-tuning/SKILL.md`). SDK wheel 0.1.2 was installed from the sdk_wheels volume.

## Work
1. Applied plan 01 actions 1-15 (ladder steps 1 comments and 2 synonyms) to 5 metric view YAMLs: claims_financials, claim_lines, participations, policy_premium, policy_results. data_quality was not changed.
2. Did not apply actions 16-17 (broker office): they need the owner to confirm that broker office = `Client Name`, and this unattended session cannot get that confirmation.
3. `mv_yaml validate` rc 0 (0 errors, 11 MV004 literal-schema warnings, the same as before). `manifest.build_manifest` equals the committed manifest.json, so it was not rewritten.
4. ontology-metric-views: `bundle validate --strict` OK, then `bundle deploy --target dev` (source-linked; 0 changed, 3 unchanged). Ran `bundle run register_metric_views --target dev`: run 78396893799053 (job 564324695717421) SUCCESS, 18:24:43Z-18:28:17Z, with generate_manifest, register_each_mv, smoke_test and cardinality_test all SUCCESS. `DESCRIBE TABLE EXTENDED ... AS JSON` shows the new synonyms and comments on the registered views.
5. The agent file did not change, so ontology-genie-agents was not redeployed (`bundle validate --strict` OK).
6. Re-evaluation: `benchmark.run_eval` eval run `01f1f590bda01dc897a46530a99a8847`. It started 2026-12-11T18:29:02Z, after the build run started and after the registration run, and ended DONE.
   * Results came back keyed by Genie benchmark id, because `questions=` was not passed. I mapped all 142 back to question ids with `benchmark.benchmark_id` (0 unmapped).
   * Tuning: 77/110 (70.0%, +1.8 pp). Holdout: 23/32 (71.9%; numbers only).
7. Appended the history entry (`iteration_01`). Wrote `iterations/01.md` with `write_iteration_md`, plus a section for the delta, method notes and defects. Marked tuning_plan_01.md APPLIED, with an outcome for every action (0 rows left `planned`). Wrote tuning_plan_02.md.
8. `benchmark.asymptote`: not reached (1 of the 3 required plans applied). Holdout gap 3.1 pp.

## Results vs baseline (tuning split)
* Fixed: a-023, b-023, x-032 (targeted). b-048, x-006 and x-007 also passed; they are benchmark defects, so this is run-to-run variance.
* Regressed: a-042, b-040, x-004, x-021. Net +2, so nothing was reverted. Plan 01 may have contributed to x-004 and x-021; they are triaged in plan 02.
* 33 tuning failures remain. Plan 02 classifies them: 20 benchmark defects, 7 ambiguity, 3 join issue, 1 filter/edge, 1 synonym gap, 1 unit/format. A script check confirmed that every failure is cited and no holdout id is cited in plan 01, iterations/01.md or plan 02.

## Caveats
* For x-004, x-018, x-021, x-027, x-033 and x-035 I read only truncated excerpts of Genie's SQL, so their triage is inferred. Plan 02 flags each one and asks session 13 to re-read them in full.
* Plan 02 action 8 is an agent example SQL (step 10) for x-002 and x-016, backed by exhaustion records. No agent change was made in this iteration.

## Checks
| Check | Result |
|---|---|
| mv_yaml validate | pass: rc 0, 0 errors |
| manifest.json matches build_manifest | pass |
| bundle validate --strict (ontology-metric-views, dev) | pass |
| bundle deploy (ontology-metric-views, dev) | pass |
| register_metric_views after YAML change | pass: run 78396893799053 SUCCESS, started 18:24:43Z, after the edits |
| bundle validate --strict (ontology-genie-agents, dev) | pass |
| iteration_01 | pass: plan 01 marked applied with an outcome per action; iterations/01.md; history entry from eval started 18:29:02Z |
| next_plan | pass: tuning_plan_02.md written |
| mv_first | pass: no agent instruction or example SQL changed since the baseline |

## For session 13 (iteration 2)
* Apply plan 02. Re-read the full Genie SQL for the inferred items first.
* Pass `questions=qs` to `run_eval` so results map to question ids directly.
* The owner still needs to confirm broker office = Client Name, and to review the 20 benchmark defects that cap tuning accuracy.

## Requests
* Owner (normal): confirm whether "broker office" means `Client Name` (x-010, x-041, x-043). Review the benchmark defects listed in tuning_plan_02.md.
