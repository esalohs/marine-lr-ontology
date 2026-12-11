# Session 11 (wave 7): Benchmark Baseline & Tuning Plan 01

Build run 664960458259955, mode edit + allow_execute + allow_deploy, branch `genie-build-marine_lr` (repos.get: head fea70d7). This was the first run of the session: there was no earlier 11 status file. No Git commands were run.

## Context read
waves.json session 11, plan 11, PROJECT_MEMORY.md, sdk_config.json, and the summaries of sessions 09, 10a, 10b and 10c. The skill loader could not find the `ontology-tuning` skill by its UC id, so I read the fallback (`SKILL.md` + `references/templates.md`) from the SDK checkout. The SDK wheel 0.1.2 was installed from the sdk_wheels volume.

## Work
1. Loaded `docs/tuning/benchmark/*.yml`: 142 questions. `benchmark.coverage` found 0 problems (cross-view share 0.31). `assign_splits` put 110 questions in tuning and 32 in holdout. The split map is in `docs/tuning/splits.json`.
2. Added all 142 questions to the agent file as the `benchmarks` section (`to_space_benchmarks`, written with `geniespace.space_to_json`). The output still round-trips byte-identically for the unchanged parts, `validate_space` reports no problems, and the file has no literal identifiers. **Conflict noted:** plan task 2 says "tuning-split benchmarks", but the manifest scope ("add the benchmarks") and the tuning skill load every question so that one eval run scores both splits. I followed the manifest.
3. Ran `geniespace render agents .rendered --params ../docs/registration/resolved_target.json --check` in-process: rc 0, "target schema and 6 identifiers resolve". `.rendered/` is the gitignored build artifact.
4. Ran `bundle validate --strict --target dev` (ontology-genie-agents): OK. Ran `bundle deploy --target dev`: 1 changed, 0 created or deleted. Space `01f1f584467310f091d375d1d1c38bdb` (from bundle summary) now has update_time 2026-12-11T17:37:02Z and 142 benchmarks.
5. Baseline: `benchmark.run_eval` eval run `01f1f5898fa510b2b318b5d2a97dd11f`. It started 2026-12-11T17:37:39Z, after the build run start (16:23:49Z), and ended DONE.
   * Tuning: 75/110 (68.2%). Holdout: 24/32 (75.0%). Overall: 99/142.
   * 140 of 142 questions generated SQL that succeeded. 2 questions need review (both in the tuning split). No unit mismatches.
   * Wrote `accuracy_history.json` (baseline entry) and `iterations/00_baseline.md` with `write_iteration_md`. It lists tuning failures only.
6. Triaged the 35 tuning-split failures into `tuning_plan_01.md`. Each one has exactly one category and ladder step:
   * Benchmark defect: 15
   * Ambiguity: 8
   * Filter / edge: 6
   * Synonym gap: 4
   * Join issue: 2
   * The plan has 16 metric view actions (steps 1-2), 1 conditional glossary action, and no agent actions.
   * A script check confirmed that every failure id is cited and no holdout id is cited.

## Triage caveats
* The eval API does not expose the grader's reasons. I classified each failure by reading Genie's SQL next to `expected_sql`, and by re-running both read-only to see what share of the expected numeric values Genie's result contains.
* For several cross-view failures, I read only truncated excerpts of Genie's SQL. For those, the per-question explanations are inferred from the excerpts and the value comparison, not from the full SQL: x-007, x-008, x-012, x-020, x-025 and x-039.
* "Broker office" (x-010, x-041, x-043) has no glossary term or column. The benchmark maps it to `Client Name`, but this mapping is unconfirmed. Action 16 asks the owner to confirm it first.

## Checks
| Check | Result |
|---|---|
| benchmark.coverage (142 questions) | pass: 0 problems |
| geniespace render --check | pass: rc 0 |
| validate_space (source and rendered) | pass: no problems |
| bundle validate --strict (ontology-genie-agents, dev) | pass |
| bundle deploy (ontology-genie-agents, dev) | pass: 1 changed |
| bundle validate --strict (ontology-metric-views, dev; read-only, for the wave validate_bundles) | pass |
| baseline_results | pass: eval DONE, started after the build run, tuning and holdout accuracy recorded |
| tuning_plan_01 | pass: all 35 tuning failures classified, 0 holdout ids cited |

## For session 12 (iteration 1)
* Apply plan 01: metric view comments and synonyms, then redeploy the metric views and re-register.
* 15 failures are benchmark defects. The benchmark is frozen, so they cap tuning accuracy at roughly 82% (90/110) unless the owner revises the benchmark.
* The owner should confirm the broker office = Client Name mapping.
* Optional: `TRY_DIVIDE` in data_quality `Pass Rate`.

## Requests
* Owner (normal): review the 15 benchmark defects in tuning_plan_01.md. Also confirm whether "broker office" means `Client Name`.
