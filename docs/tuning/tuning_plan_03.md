# Tuning Plan 03 — marine_cargo_loss_ratio_agent

Written by: iteration 2 (session 13, 2026-12-11), from the tuning-split failures of eval run `01f1f598616d132ca44573fda1ed354f` (see `iterations/02.md`).
Applied by: iteration 3 (session 14). **Status: APPLIED** 2026-12-11 (register run 861317783323127 SUCCESS, agents deployed 20:11:20Z, eval run `01f1f59f16601f4e92b2d9d5d4e18e47`: tuning 85/110, +0.0 pp; see `iterations/03.md`).
Rule: MV-first (ladder steps 1-8 before 9-10). Holdout: numbers only (24/32); no holdout question is cited here.

Iteration 2 tuning split: 85/110 correct (77.3%), +7.3 pp over iteration 1. 25 tuning-split failures, each classified below with exactly one category and one ladder step.

Triage method: Genie's full SQL from the iteration 2 eval was read next to `expected_sql` for a-031, a-039, b-022, x-022 and (from the iteration 1 eval, in full) x-018. Benchmark defects carried from plans 01-02 were not re-triaged.

## Actions by metric view

### mv_marine_cargo_loss_ratio_policy_results

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 1 | a-031, b-022 | Ambiguity | 2 synonyms | Steps 1 (iteration 1) and 8 (iteration 2) did not move Genie off the USD measures here. Remove synonym "gross incurred" from `Incurred Loss USD` and "gross premium" from `Gross Written Premium USD` (they stay on claims_financials `Gross Incurred Amount` and policy_premium `Gross Written Premium`). Watch for regressions on loss-ratio questions that say "gross premium" | Genie picks the native-currency measures and filters/returns Currency Code | applied | b-022 now uses policy_premium Gross Written Premium with Currency Code (still graded fail: RANK vs LIMIT, reclassified defect); a-031 still answers from Incurred Loss USD; no loss-ratio regression |

### mv_marine_cargo_loss_ratio_data_quality

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 2 | a-039 | Synonym gap | 2 synonyms | Genie used `COUNT(DISTINCT Check Name)` for "reconciliation checks ran". Add synonyms "checks run", "number of checks", "reconciliation checks" to `Assertion Count`, and comment "each assertion row is one check run; use this measure to count checks run" | Genie uses `Assertion Count` | applied | fixed: a-039 passes with MEASURE(`Assertion Count`) |

### mv_marine_cargo_loss_ratio_participations

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 3 | x-018 | Join issue | 1 comment | Confirmed from the full SQL: Genie joins participations to claim financials on Broker Claim Number and Currency Code. Add to `Broker Claim Number` comment: "join participations to claim financials on Broker Claim Number only (participation currency can differ)" | Participation counts are not dropped | applied | still failing: Genie still joins on Broker Claim Number and Currency Code |

### Agent (steps 9-10, exhaustion record required)

| # | Question ids | Category | Ladder step | Change | Exhaustion record | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 4 | x-022 | Ambiguity | 9 instruction | One text instruction: "'premium written' or 'gross premium' without 'USD' means native premium from mv_marine_cargo_loss_ratio_policy_premium, returned with Currency Code; USD amounts come from policy_results". Apply only if action 1 does not already fix x-022 in a pre-check; otherwise mark reverted-not-needed | see records below | applied | pre-check after action 1 still failed, so applied; fixed: x-022 uses policy_premium native premium with Currency Code |

## Exhaustion records

```json
[
  {"question_id": "x-022", "category": "Ambiguity",
   "tried": [{"step": 1, "iteration": 2, "result": "still failing: Policy Inception Date comment moved Genie to Inception Month, but it answers with USD premium from policy_results"},
             {"step": 2, "iteration": 1, "result": "still failing: synonyms on Inception Month and 'premium written' on policy_premium Gross Written Premium"},
             {"step": 3, "iteration": 2, "result": "still failing: display_name Policy Inception Month in both views"},
             {"step": 4, "iteration": 2, "result": "not applicable: no format problem"},
             {"step": 5, "iteration": 2, "result": "not applicable: expressions are correct"},
             {"step": 6, "iteration": 2, "result": "not applicable: the native premium measure exists"},
             {"step": 7, "iteration": 2, "result": "not applicable: cross-view join written in Genie SQL, not a metric view join"},
             {"step": 8, "iteration": 2, "result": "still failing: Reporting Currency Conversion glossary term + DRAFT page updated with the USD-denominated vs USD-converted rule"}]}
]
```

## Deferred / owner

| Question ids | Category | Ladder step | Note |
|---|---|---|---|
| x-010, x-043 | Ambiguity | 1 comment (then 2, 8) | Still blocked: owner must confirm "broker office" = `Client Name` (x-041 passed this run by variance) |

## Reverts carried from the previous iteration

None. Net gain of iteration 2 is +8 tuning questions. a-039 regressed on data_quality, where only `Pass Rate` changed; it is action 2. b-048 and x-006 are benchmark defects that flip between runs.

## Benchmark defects (for the owner, not tuned)

Still failing (18): a-040, b-014, b-030, b-046, b-048, b-049, x-006, x-008, x-011, x-012, x-020, x-024, x-025, x-027, x-031, x-033, x-036, x-039. Reasons are in tuning_plan_01.md and tuning_plan_02.md. Note for the owner: a-031, b-022 and x-022 accept only the native-currency reading of "in USD" / "gross premium"; the USD-converted reading Genie gives is also defensible, so if action 1 and 4 do not fix them, consider reclassifying them as defects.

## Counts

25 tuning-split failures: Benchmark defect 18, Ambiguity 5 (a-031, b-022, x-022 planned; x-010, x-043 deferred), Synonym gap 1 (a-039), Join issue 1 (x-018). 18 + 5 + 1 + 1 = 25.
Planned: 3 metric view actions (steps 1, 2), 1 agent instruction with an exhaustion record, 1 deferred row.
