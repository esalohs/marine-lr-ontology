# Metric view registration results (session 06, build run 664960458259955)

## Run

| Field | Value |
|---|---|
| Bundle | `ontology-metric-views` (`marine_lr-ontology-metric-views`), target `dev`, commit fda1202 (branch `genie-build-marine_lr`) |
| Job | `[dev ethan_lee] register_metric_views`, job id 564324695717421 |
| Run id | 1113141791466777 |
| Started | 2026-12-11T16:27:14Z (epoch ms 1797006434745), after build run 664960458259955 started (epoch ms 1797006229889) |
| Ended | 2026-12-11T16:31:10Z (epoch ms 1797006670348) |
| Result state | **SUCCESS** (TERMINATED) |
| SDK imported | installed wheel 0.1.2 (`environment_key: sdk`, `releases/0.1.2/genie_ontology_modeled_knowledge_sdk-0.1.2-py3-none-any.whl` in the SDK `sdk_wheels` volume); no vendored copy in the bundle (no `src/genie_ontology_modeled_knowledge_sdk_vendored/`) |

## Repair note

The previous build run (181874387753600, job run 618470839462925) failed because `register_single_mv` called `dbutils.jobs.taskValues.set` inside a for-each iteration. The owner removed that call (the notebook now ends with `dbutils.notebook.exit(json.dumps(summary))` only). This run used the fixed notebook (source-linked deploy, 0 created / 3 unchanged).

## Per-view registration

`register_each_mv`: 6/6 iterations SUCCESS, 0 failed. Cross-checked in `information_schema.tables`: all 6 are `METRIC_VIEW`, `last_altered` 16:29:17-16:30:42Z on 2026-12-11 (inside this run).

| Manifest entry | View | Registered | Columns | Iteration run |
|---|---|---|---|---|
| mv_marine_cargo_loss_ratio_claim_lines | `${target_catalog}.${target_schema}.mv_marine_cargo_loss_ratio_claim_lines` | yes | 20 | 93654542330266 |
| mv_marine_cargo_loss_ratio_claims_financials | `${target_catalog}.${target_schema}.mv_marine_cargo_loss_ratio_claims_financials` | yes | 19 | 457600303877605 |
| mv_marine_cargo_loss_ratio_data_quality | `${target_catalog}.${target_schema}.mv_marine_cargo_loss_ratio_data_quality` | yes | 9 | 902272171920110 |
| mv_marine_cargo_loss_ratio_participations | `${target_catalog}.${target_schema}.mv_marine_cargo_loss_ratio_participations` | yes | 15 | 622657762811794 |
| mv_marine_cargo_loss_ratio_policy_premium | `${target_catalog}.${target_schema}.mv_marine_cargo_loss_ratio_policy_premium` | yes | 14 | 125542047749298 |
| mv_marine_cargo_loss_ratio_policy_results | `${target_catalog}.${target_schema}.mv_marine_cargo_loss_ratio_policy_results` | yes | 23 | 634777190030696 |

## Tests

| Task | Result | Output |
|---|---|---|
| generate_manifest | SUCCESS | 6 views, 11 warnings (MV004 literal schema, see session 05) |
| register_each_mv | SUCCESS | 6/6 iterations succeeded |
| smoke_test | SUCCESS | 6 metric views, 6 passed, 0 failed |
| cardinality_test | SUCCESS | 6 metric views, 2 checked (views with joins), 0 failed |

Registration is **accepted**: the run finished SUCCESS after this build run started, every `manifest.json` entry is registered, and the smoke and cardinality tests passed using the installed SDK wheel 0.1.2.
