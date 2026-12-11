# Tuning Summary — marine_cargo_loss_ratio_agent

Written by session 17 (wave 13, build run 664960458259955, 2026-12-11) from `accuracy_history.json`, `tuning_plan_01.md` .. `tuning_plan_04.md` and `iterations/00_baseline.md` .. `06.md`. Holdout read as numbers only.

## Result

Stop rule: reached at iteration 4 (`benchmark.asymptote`: "tuning accuracy gained < 1.0 pp in each of the last 2 iterations; holdout within 2.0 pp of its best"; fix_iterations 4, last_deltas_pp [0.0, 0.9091], holdout_gap_pp 0.0, exhausted false). Iterations 5 and 6 recorded 'converged at iteration 4' and changed nothing. 4 tuning plans applied (MIN_FIX_ITERATIONS = 3).

Accuracy targets (recorded, not gated): final tuning 78.2% (86/110), holdout 81.2% (26/32); +10.0 pp tuning and +6.2 pp holdout over the baseline.

## Accuracy curve

| Iteration | Label | Tuning accuracy | Delta (pp) | Holdout accuracy | Holdout gap to best (pp) |
|---|---|---|---|---|---|
| 0 | baseline | 68.2% (75/110) | — | 75.0% (24/32) | 0.0 |
| 1 | iteration_01 | 70.0% (77/110) | +1.8 | 71.9% (23/32) | 3.1 |
| 2 | iteration_02 | 77.3% (85/110) | +7.3 | 75.0% (24/32) | 0.0 |
| 3 | iteration_03 | 77.3% (85/110) | 0.0 | 78.1% (25/32) | 0.0 |
| 4 | iteration_04 | 78.2% (86/110) | +0.9 | 81.2% (26/32) | 0.0 |

Eval runs: 01f1f5898fa510b2b318b5d2a97dd11f (0), 01f1f590bda01dc897a46530a99a8847 (1), 01f1f598616d132ca44573fda1ed354f (2), 01f1f59f16601f4e92b2d9d5d4e18e47 (3), 01f1f5a57e511d43a261510e2abefeb0 (4).

## Changes by ladder step

Counts are `accuracy_history.json` change entries (one entry can group several plan actions on one view). Plan action rows: plan 01 15 applied, plan 02 8 applied, plan 03 4 applied, plan 04 2 applied; 0 reverted in any plan.

| Step | Layer | Iterations | Actions applied | Actions reverted |
|---|---|---|---|---|
| 1 | metric view comment | 1, 2, 3, 4 | 11 | 0 |
| 2 | metric view synonyms | 1, 3 | 6 (iteration 3 removed the 'gross incurred' / 'gross premium' synonyms from policy_results as a planned action, not a revert) | 0 |
| 3 | metric view display_name | 2 | 1 (Policy Inception Month) | 0 |
| 4 | metric view format | — | 0 | 0 |
| 5 | measure expression / FILTER | 2 | 1 (Pass Rate TRY_DIVIDE) | 0 |
| 6 | new measure / dimension | — | 0 | 0 |
| 7 | join fix / grain move | — | 0 | 0 |
| 8 | glossary term + DRAFT UC Page | 2 | 1 (Reporting Currency Conversion, page 3d71394f) | 0 |
| 9 | agent instruction | 3 | 1 | 0 |
| 10 | agent example SQL | 2 | 1 | 0 |

## Agent-layer changes

2 agent changes in total (1 text instruction, 1 example SQL), each with an exhaustion record covering steps 1-8.

| Change | Question ids | Why the metric view / glossary steps were not enough (exhaustion record) |
|---|---|---|
| Example SQL 75a541c8 (iteration 2, step 10): policy_results by Underwriting Year LEFT JOIN claim_lines by year + currency | x-002, x-016 | `tuning_plan_02.md`: step 1 tried in iteration 1 (still failing); steps 2-8 not applicable (the answer spans two views at different grains, the join is written in Genie SQL, no measure, naming, format or glossary problem). Multi-step cross-view question, so example SQL is allowed |
| Text instruction (iteration 3, step 9): 'premium written' / 'gross premium' without USD = native premium from policy_premium with Currency Code | x-022 | `tuning_plan_03.md`: steps 1, 2, 3 and 8 tried in iterations 1-2 (still failing); steps 4-7 not applicable. Fixed x-022 in iteration 3 and kept |

## Remaining tuning-split failures

24 tuning-split failures after iteration 4 (from `iterations/04.md`): 19 benchmark defects, 4 Ambiguity, 1 Join issue. Steps tried come from `accuracy_history.json`.

| Question id | Category | Steps tried | Recommended next fix |
|---|---|---|---|
| x-010 | Ambiguity | none (deferred) | Owner: confirm "broker office" = `Client Name`; then step 1 comment, 2 synonym, 8 glossary |
| x-041 | Ambiguity | none (deferred) | Same as x-010 |
| x-043 | Ambiguity | none (deferred) | Same as x-010 |
| a-031 | Ambiguity | 1 (it 1), 8 (it 2), 2 (it 3); steps 1-8 that apply exhausted | Owner: reclassify as benchmark defect (USD-converted reading is defensible); single-view question, so step 10 is not allowed |
| x-019 | Join issue | none | Step 1 comment on claim_lines `Currency Code`: join claim lines to claim financials on Broker Claim Number AND Currency Code (possible side effect of iteration 4 action 1) |
| b-022 | Benchmark defect | 2 (it 1), 8 (it 2), 2 (it 3) | Owner: accept equivalent SQL (RANK() <= 10 vs LIMIT 10, IS NOT NULL filters) |
| b-014 | Benchmark defect | 2 (it 1) | Owner: fix expectation (`tuning_plan_01.md` / `02.md`) |
| x-027 | Benchmark defect | 1 (it 1) | Owner: fix expectation (`tuning_plan_01.md` / `02.md`) |
| x-033 | Benchmark defect | 1 (it 1) | Owner: fix expectation (`tuning_plan_01.md` / `02.md`) |
| x-036 | Benchmark defect | 1 (it 1) | Owner: fix expectation (Genie returns the one count the question asks for) |
| a-040, b-030, b-046, b-048, b-049, x-008, x-011, x-012, x-020, x-024, x-031 | Benchmark defect | none (not tuned) | Owner: fix expectations (reasons in `tuning_plan_01.md` / `02.md`) |
| x-021 | Benchmark defect | none (not tuned) | Owner: expectation sums native paid fees across currencies; agent rules require a split by Currency Code |
| x-028 | Benchmark defect | none (not tuned) | Owner: expectation adds a policy count the question does not ask for |
| a-046 | Benchmark defect | none (not tuned) | Owner: reword the question ("none if ..." invites a text answer; numeric value is the same) |

## Benchmark defects reported

19 still failing after iteration 4: a-040, a-046, b-014, b-022, b-030, b-046, b-048, b-049, x-008, x-011, x-012, x-020, x-021, x-024, x-027, x-028, x-031, x-033, x-036. Benchmark files were not edited during tuning (frozen after the baseline); the owner decides on each expectation. Fixing them would not change the semantic layer, only the measured accuracy.
