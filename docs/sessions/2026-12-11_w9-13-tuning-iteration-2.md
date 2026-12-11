# Session 13 (wave 9): Tuning Iteration 2 (MV-First)

Build run 664960458259955, mode edit + allow_execute + allow_deploy, branch `genie-build-marine_lr` (repos.get: head 6d3c78d). First run of the session (continuation 0, no earlier 13 status file). No Git commands were run.

## Context read
waves.json session 13, plan 12, PROJECT_MEMORY.md, sdk_config.json, session 12 summary and status, tuning_plan_02.md, iterations/01.md, pages_results.md. The `ontology-tuning` skill was read from the SDK checkout fallback. SDK wheel 0.1.2 installed from the sdk_wheels volume.

## Work
1. Re-read the full iteration 1 Genie SQL for x-004 and x-018 (plan 02 asked for it); both matched the inferred triage.
2. Applied plan 02 actions 1-8:
   * Step 1 comments: claims_financials `Net Incurred Amount`; claim_lines view comment, `Underwriting Year`, `Claim Line Count`; policy_results `Policy Inception Date`.
   * Step 3: display_name `Policy Inception Month` on `Inception Month` (policy_results, policy_premium).
   * Step 5: data_quality `Pass Rate` uses TRY_DIVIDE, plus comment and synonyms success rate / pass rate.
   * Step 8: plan 02 asked for a new glossary term. Applied it as an update of the existing `Reporting Currency Conversion` term (docs/semantics) and its DRAFT UC Page 3d71394f (created by session 07 in this run), because the approval covers updating pages this run created, not creating new ones.
   * Step 10: one example SQL (id 75a541c8) in the agent file, backed by the plan 02 exhaustion records for x-002 / x-016. It was run against the registered views first (16 rows; 2026 kept by the left join).
3. `mv_yaml validate` rc 0 (0 errors, 11 pre-existing MV004 warnings). `build_manifest` equals manifest.json (not rewritten). `parse_glossary` parses 30 terms. `validate_space` returns [] (source and rendered).
4. ontology-metric-views: `bundle validate --strict` OK, `bundle deploy --target dev` (0 changed, 3 unchanged, source-linked). `bundle run register_metric_views --target dev`: run 66831266234856 (job 564324695717421) SUCCESS 19:17:52Z-19:21:50Z, smoke 6/6, cardinality 0 failed. `DESCRIBE TABLE EXTENDED ... AS JSON` shows TRY_DIVIDE, the new synonyms, display_name and comments.
5. UC Page: `upsert_pages(..., only_ids=[3d71394f...], status=DRAFT)` updated synonyms + body; a follow-up dry run reports unchanged.
6. ontology-genie-agents: `geniespace render --params docs/registration/resolved_target.json --check` rc 0 (6 identifiers resolve; run in-process because a subprocess had no runtime auth). `bundle validate --strict` OK, `bundle deploy --target dev` updated the space; space update_time 19:23:21Z shows the 3 example SQLs and 142 benchmarks.
7. Eval: `benchmark.run_eval(questions=qs)` run `01f1f598616d132ca44573fda1ed354f`. It started 19:23:44Z, after the build run, the registration and the agent deploy, and ended DONE with 142/142 mapped.
   * Tuning: 85/110 (77.3%, +7.3 pp). Holdout: 24/32 (75.0%; numbers only).
8. Appended `iteration_02` to accuracy_history.json. Wrote iterations/02.md with `write_iteration_md` plus sections for the delta, method notes and defects. Marked tuning_plan_02.md APPLIED with an outcome for every action (0 rows left planned). Wrote tuning_plan_03.md. A script check found every tuning failure cited in plan 03 and no holdout id in plan 02, plan 03 or iterations/02.md.
9. `benchmark.asymptote`: not reached (2 of 3 plans; last deltas 1.8, 7.3 pp; holdout gap 0.0 pp).

## Results vs iteration 1 (tuning split)
* Fixed: a-013, a-042, x-002, x-003, x-004, x-016 (targeted). x-035, x-041, b-040, x-021 and a-032 also passed; they are defects or deferred items, so this is run-to-run variance.
* Regressed: a-039 (synonym gap, plan 03 action 2), plus b-048 and x-006 (defects). Net +8, so nothing was reverted.
* Still failing although targeted: a-031, b-022, x-022. Plan 03 tries step 2 (remove the overlapping synonyms from policy_results) and, for x-022, a step 9 instruction with an exhaustion record.

## Checks
| Check | Result |
|---|---|
| mv_yaml validate | pass: rc 0, 0 errors |
| manifest.json matches build_manifest | pass |
| bundle validate --strict (ontology-metric-views, dev) | pass |
| bundle deploy (ontology-metric-views, dev) | pass |
| register_metric_views after YAML change | pass: run 66831266234856 SUCCESS, started 19:17:52Z after the edits |
| geniespace render --check + validate_space | pass |
| bundle validate --strict (ontology-genie-agents, dev) | pass |
| bundle deploy (ontology-genie-agents, dev) | pass |
| iteration_02 | pass: plan 02 APPLIED; iterations/02.md; history entry from eval started 19:23:44Z |
| next_plan | pass: tuning_plan_03.md written |
| mv_first | pass: the only agent change since baseline (example SQL, x-002/x-016) has exhaustion records in plan 02; plan 03's instruction has one too |

## For session 14 (iteration 3)
* Apply plan 03. Action 1 removes synonyms that loss-ratio questions may use, so check the loss-ratio questions for regressions.
* Pass `questions=qs` to `run_eval`. On serverless, run `geniespace.main([...])` in-process, not through a subprocess.

## Requests
* Owner (normal): confirm whether "broker office" means `Client Name` (x-010, x-043). Review the 18 benchmark defects, and the a-031 / b-022 / x-022 expectations, which accept only the native-currency reading.
