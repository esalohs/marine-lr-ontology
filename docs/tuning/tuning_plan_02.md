# Tuning Plan 02 — marine_cargo_loss_ratio_agent

Written by: iteration 1 (session 12, 2026-12-11), from the tuning-split failures of eval run `01f1f590bda01dc897a46530a99a8847` (see `iterations/01.md`).
Applied by: iteration 2 (session 13).
Status: **APPLIED** 2026-12-11 by session 13 (build run 664960458259955). Eval run `01f1f598616d132ca44573fda1ed354f`: tuning 85/110 (77.3%, +7.3 pp). See `iterations/02.md`.
Rule: MV-first (ladder steps 1-8 before 9-10). Holdout: numbers only (23/32); no holdout question is cited here.

Iteration 1 tuning split: 77/110 correct (70.0%), +1.8 pp over baseline. 33 tuning-split failures, each classified below with exactly one category and one ladder step.

Triage method: Genie's SQL from the iteration 1 eval was read next to `expected_sql`. For a-013, a-031, b-014, b-022, b-040, a-042, x-002, x-003, x-016, x-022, x-036 and x-039 the relevant part of Genie's SQL was fully visible. For x-004, x-018, x-021, x-027, x-033 and x-035 only a truncated excerpt was read, so the explanation is inferred from the excerpt; session 13 should re-read those in full before applying an action.

## Actions by metric view

### mv_marine_cargo_loss_ratio_claims_financials

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 1 | a-031 | Ambiguity | 8 glossary | Steps 1 (comments, iteration 1) did not move Genie off policy_results `Incurred Loss USD`; steps 2-3 would only reshuffle the same "gross incurred" synonym both views legitimately carry. Add glossary term "USD-denominated vs USD-converted" in docs/semantics (+ draft UC Page update): "in USD" on claim-financial questions means native USD rows (`Currency Code = 'USD'`); FX-converted USD is policy_results | Genie filters claims_financials on Currency Code | applied | Applied as an update of the existing Reporting Currency Conversion term + DRAFT page 3d71394f (session approval covers updating pages this run created, not new pages). a-031 and b-022 still fail: Genie keeps policy_results USD measures |
| 2 | x-004 | Ambiguity | 1 comment | (Inferred from a truncated excerpt.) Comment on `Net Incurred Amount`: a gross vs net-of-recoveries comparison shows `Gross Incurred Amount`, `Recovered Amount` and `Net Incurred Amount` together | Recovered column returned | applied | x-004 fixed (full Genie SQL re-read first: Recovered Amount was missing, as inferred) |

### mv_marine_cargo_loss_ratio_claim_lines

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 3 | a-013 | Ambiguity | 1 comment | View comment (iteration 1) moved Genie to claim_lines but it still returns `Claim Line Count`. Put the rule on the measure itself: `Claim Line Count` comment "only for 'how many lines'; to list claim lines show Settled Amount and Outstanding Amount" | Genie returns amounts | applied | a-013 fixed |
| 4 | x-003 | Filter / edge | 1 comment | Extra Interest filter is gone after iteration 1, but Genie still does not group GA incurred by currency. Add to the view comment and `Underwriting Year` comment: native measures are always returned with `Currency Code` when combined with policy_results | GA years returned per currency | applied | x-003 fixed |

### mv_marine_cargo_loss_ratio_policy_premium

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 5 | b-022 | Ambiguity | 8 glossary | Same root cause as #1 for premium: Genie used policy_results `Insured Name` + USD premium. Covered by the same glossary term ("gross premium" without "USD" = native premium in policy_premium) | Genie ranks policy_premium Insured Name by native GWP | applied | Same glossary change as #1; b-022 still fails (policy_results Gross Written Premium USD) |
| 6 | x-022 | Synonym gap | 3 display_name | Synonyms on `Inception Month` (iteration 1) did not stop Genie truncating `Policy Inception Date` in policy_results. Add comment on policy_results `Policy Inception Date`: "for month buckets use Inception Month" (step 1 on the date field), and consider display_name "Policy Inception Month" for Inception Month in both views | Month dimension used | applied | Comment on Policy Inception Date + display_name Policy Inception Month in both views. Genie now uses Inception Month, but x-022 still fails: USD premium from policy_results instead of native premium by currency |

### mv_marine_cargo_loss_ratio_data_quality

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 7 | a-042 | Unit / format | 5 expression | Genie computed `100 * try_divide(Passed, Assertion)` instead of `Pass Rate`. Switch `Pass Rate` to `TRY_DIVIDE` (carried note from plan 01, session 10a: plain `/` fails on empty slices) and add a comment "fraction 0-1; use this measure for success rate / pass rate" plus synonym "success rate" | Genie uses `Pass Rate` | applied | a-042 fixed. a-039 (same view, Assertion Count) regressed; triaged in plan 03 |

### Agent (steps 9-10, exhaustion record required)

| # | Question ids | Category | Ladder step | Change | Exhaustion record | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 8 | x-002, x-016 | Join issue | 10 example SQL | One example SQL for "policy_results by Underwriting Year next to claim_lines by currency": start from policy_results, LEFT JOIN claim_lines aggregated by Underwriting Year + Currency Code, no IS NOT NULL on the year | see records below | applied | Example SQL 75a541c8 (loss ratio by year next to claim-line outstanding by currency; not a benchmark copy). x-002 and x-016 fixed |

## Exhaustion records

```json
[
  {"question_id": "x-002", "category": "Join issue",
   "tried": [{"step": 1, "iteration": 1, "result": "still failing: Genie starts from claim_lines and keeps IS NOT NULL on Underwriting Year"},
             {"step": 2, "iteration": 1, "result": "not applicable: correct measures and dimensions are already picked"},
             {"step": 3, "iteration": 1, "result": "not applicable: no naming problem"},
             {"step": 4, "iteration": 1, "result": "not applicable: no format problem"},
             {"step": 5, "iteration": 1, "result": "not applicable: the IS NOT NULL filter is Genie-written, not a metric view expression"},
             {"step": 6, "iteration": 1, "result": "not applicable: the answer needs two views at different grains; no single-view measure can hold it"},
             {"step": 7, "iteration": 1, "result": "not applicable: the join is between two metric views in Genie SQL, not a metric view join"},
             {"step": 8, "iteration": 1, "result": "not applicable: no business term is misread"}]},
  {"question_id": "x-016", "category": "Join issue",
   "tried": [{"step": 1, "iteration": 1, "result": "still failing: same pattern as x-002"},
             {"step": 2, "iteration": 1, "result": "not applicable: correct measures picked"},
             {"step": 3, "iteration": 1, "result": "not applicable"},
             {"step": 4, "iteration": 1, "result": "not applicable"},
             {"step": 5, "iteration": 1, "result": "not applicable: Genie-written filter"},
             {"step": 6, "iteration": 1, "result": "not applicable: two grains"},
             {"step": 7, "iteration": 1, "result": "not applicable: cross-view join in Genie SQL"},
             {"step": 8, "iteration": 1, "result": "not applicable: no term misread"}]}
]
```

## Deferred / owner

| Question ids | Category | Ladder step | Note |
|---|---|---|---|
| x-010, x-041, x-043 | Ambiguity | 1 comment (then 2, 8) | Plan 01 #16-17 still blocked: owner must confirm "broker office" = `Client Name` before any synonym or glossary change |
| x-018 | Join issue | 1 comment | (Inferred from a truncated excerpt.) Genie aggregates participations per claim and Currency Code; re-read the full SQL, then add to participations `Broker Claim Number` comment "join participations to claim financials on Broker Claim Number only" |

## Reverts carried from the previous iteration

None. Net gain of iteration 1 is +2 tuning questions. x-004 and x-021 regressed on views whose comments changed in iteration 1; x-004 is action #2 above, x-021 is classified a benchmark defect below.

## Benchmark defects (for the owner, not tuned)

Carried from plan 01: a-032, a-040, b-030, b-046, b-048, b-049, x-006, x-007, x-008, x-011, x-012, x-020, x-024, x-025, x-031 (b-048, x-006, x-007 passed in iteration 1 by run-to-run variance).

New in iteration 1:

| Question id | Category | Ladder step | Problem with the expectation |
|---|---|---|---|
| b-014 | Benchmark defect | none | Question asks for claim references and currency; Genie returns exactly that; expected adds outstanding amounts |
| b-040 | Benchmark defect | none | Genie returns `Claim Frequency` by client as asked; expected adds `Claim Count` |
| x-021 | Benchmark defect | none | (Inferred from a truncated excerpt.) Expected sums native-currency paid fees across currencies per month; Genie keeps currency |
| x-027 | Benchmark defect | none | (Inferred from a truncated excerpt.) Genie pivots claim vs fee into columns per currency; expected keeps one row per Line Kind |
| x-033 | Benchmark defect | none | (Inferred from a truncated excerpt.) Genie returns the share as a x100 percentage with 0 for years without USD claims; expected returns a fraction and NULL |
| x-035 | Benchmark defect | none | (Inferred from a truncated excerpt.) Genie now uses claim_lines `Loss Date` as intended; expected is a single count for a yes/no question |
| x-036 | Benchmark defect | none | Question asks one count; Genie returns it; expected adds a second count |
| x-039 | Benchmark defect | none | Expected ranks the top claim on a sum across currencies; Genie ranks within currency, per the metric view comment |

## Counts

33 tuning-split failures: Benchmark defect 20 (12 carried defects still failing: a-032, a-040, b-030, b-046, b-049, x-008, x-011, x-012, x-020, x-024, x-025, x-031; plus 8 new), Ambiguity 7 (a-013, a-031, b-022, x-004 planned; x-010, x-041, x-043 deferred), Filter / edge 1 (x-003), Synonym gap 1 (x-022), Unit / format 1 (a-042), Join issue 3 (x-002, x-016 planned; x-018 deferred). 20 + 7 + 1 + 1 + 1 + 3 = 33.
Planned: 7 metric view / glossary actions (steps 1, 3, 5, 8), 1 agent example SQL with exhaustion records, 2 deferred rows.
