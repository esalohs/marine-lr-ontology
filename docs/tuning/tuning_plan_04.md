# Tuning Plan 04 — marine_cargo_loss_ratio_agent

Status: APPLIED by iteration 4 (session 15, 2026-12-11); eval run `01f1f5a57e511d43a261510e2abefeb0`, tuning 86/110 (+0.9 pp). See `iterations/04.md`. Asymptote reached after this iteration.

Written by: iteration 3 (session 14, 2026-12-11), from the tuning-split failures of eval run `01f1f59f16601f4e92b2d9d5d4e18e47` (see `iterations/03.md`).
Applied by: iteration 4 (session 15), unless `benchmark.asymptote` already returns reached=true (it did not after iteration 3: last deltas 7.27, 0.0 pp; holdout gap 0.0 pp).
Rule: MV-first (ladder steps 1-8 before 9-10). Holdout: numbers only (25/32); no holdout question is cited here.

Iteration 3 tuning split: 85/110 correct (77.3%), +0.0 pp over iteration 2. 25 tuning-split failures, each classified below with exactly one category.

Triage method: Genie's full SQL from the iteration 3 eval was read next to `expected_sql` for a-031, b-022, x-018, a-032, x-003 and x-030.

## Actions by metric view

### mv_marine_cargo_loss_ratio_participations

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 1 | x-018 | Join issue | 1 comment | The iteration 3 comment on `Broker Claim Number` did not stop Genie adding `Currency Code` to the join. Add to the participations `Currency Code` comment: "participation currency can differ from the claim currency; never use Currency Code as a join key to claim financials" | Genie joins on Broker Claim Number only | applied | Fixed: x-018 passes (join on Broker Claim Number only). Possible side effect: x-019 now omits Currency Code from the claim lines to claim financials join |

### mv_marine_cargo_loss_ratio_claim_lines

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 2 | x-003 | Ambiguity | 1 comment | Regressed in iteration 3: Genie summed `General Average Incurred Amount` across currencies (no Currency Code). Read the current comment first; make it say "native currency amount: always group or filter by Currency Code; never sum across currencies" | Genie returns GA incurred per Currency Code | applied | Fixed: x-003 passes (GA incurred grouped by Currency Code) |

## Deferred / owner

| Question ids | Category | Ladder step | Note |
|---|---|---|---|
| x-010, x-041, x-043 | Ambiguity | 1 comment (then 2, 8) | Still blocked: owner must confirm "broker office" = `Client Name`. x-041 regressed (Genie says broker office is not available); it passed in iteration 2 by variance |
| a-031 | Ambiguity | none left before 9 | Steps 1 (iteration 1), 8 (iteration 2) and 2 (iteration 3) tried; Genie still reads "gross incurred ... in USD" as USD-converted `Incurred Loss USD`. Single-view question, so step 10 is not allowed. Recommend the owner reclassify it as a benchmark defect (the USD-converted reading is defensible) rather than add an instruction |

## Reverts carried from the previous iteration

None. Iteration 3 net change on the tuning split is 0 (4 fixed: a-039, x-022 targeted; x-006, x-039 by variance; 4 regressed: x-003, a-032, x-030, x-041). No regression is a loss-ratio question caused by the removed synonyms; x-003's loss-ratio half is correct. The action 4 instruction fixed x-022 and is kept.

## Benchmark defects (for the owner, not tuned)

Still failing (19): a-040, b-014, b-030, b-046, b-048, b-049, x-008, x-011, x-012, x-020, x-024, x-025, x-027, x-031, x-033, x-036 (reasons in tuning_plan_01.md / 02.md), plus newly classified b-022 (Genie SQL is equivalent: RANK() <= 10 vs LIMIT 10 and IS NOT NULL filters), a-032 (expected sums native outstanding across currencies; Genie splits by currency, which the agent rules require), x-030 (same counts in long UNION shape vs expected wide shape).

## Counts

25 tuning-split failures: Benchmark defect 19, Ambiguity 5 (x-003 planned; x-010, x-041, x-043, a-031 deferred), Join issue 1 (x-018). 19 + 5 + 1 = 25.
Planned: 2 metric view actions (step 1). No agent change planned.
