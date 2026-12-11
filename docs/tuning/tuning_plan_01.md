# Tuning Plan 01 — marine_cargo_loss_ratio_agent

Written by: iteration 0 (baseline, 2026-12-11), from the tuning-split failures of eval run `01f1f5898fa510b2b318b5d2a97dd11f` (see `iterations/00_baseline.md`).
Applied by: iteration 1 (session 12).

**Status: APPLIED** (iteration 1, 2026-12-11, eval run `01f1f590bda01dc897a46530a99a8847`; see `iterations/01.md`). Actions 1-15 applied; 16-17 not applied (owner confirmation pending). Tuning 75/110 -> 77/110.
Rule: MV-first (ladder steps 1-8 before 9-10). Holdout: numbers only (24/32); no holdout question is cited here.

Baseline tuning split: 75/110 correct (68.2%). 35 tuning-split failures, each classified below with exactly one category and one ladder step.

Triage method: the Genie SQL of each failure was read next to its `expected_sql`, and both were re-run read-only on the dev metric views to compare result values (share of expected numeric values found in Genie's result). The eval grader's reasons are not exposed by the API, so "shape only" means the values match but the columns or grain differ.

## Actions by metric view

### mv_marine_cargo_loss_ratio_claims_financials

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 1 | a-023, a-031 | Ambiguity | 1 comment | Add comments on `Currency Code` and the amount measures (`Recovered Amount`, `Gross Incurred Amount`): amounts are native currency, "in USD" / "USD claims" means filter `Currency Code = 'USD'`, and there is no FX-converted claim amount in this view (converted USD losses live in policy_results) | Genie filters on Currency Code instead of refusing (a-023) or switching to policy_results (a-031) | applied | a-023 fixed; a-031 still failing (Genie still ranks policy_results `Incurred Loss USD`, the FX-converted reading) |
| 2 | x-032 | Filter / edge | 1 comment | Same comment set as #1: ratios of native amounts must be grouped by `Currency Code` | Recovery share is returned per currency, not mixed | applied | x-032 fixed |
| 3 | x-033 | Join issue | 1 comment | View comment: `Underwriting Year` is the join key to policy_results; keep rows whose year has premium but no USD claims (left join from premium) | The missing year row returns | applied | Genie now selects from the premium-year CTE (join type not visible in the truncated SQL excerpt); still failing on presentation (x100 percentage, COALESCE 0 vs NULL); reclassified benchmark defect in plan 02 |

### mv_marine_cargo_loss_ratio_claim_lines

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 4 | a-013 | Ambiguity | 1 comment | View comment: "claim lines for a policy" means the settled and outstanding amounts per claim, kind, interest and currency; `Claim Line Count` is only for "how many lines" | Genie returns amounts, not line counts | applied | still failing: Genie uses claim_lines but still returns `Claim Line Count` |
| 5 | x-002, x-016 | Filter / edge | 1 comment | Comment on `Underwriting Year`: lines without a matched policy year still count; do not add `IS NOT NULL` filters when lining up with policy_results | The dropped row (15 vs 16) returns | applied | still failing: Genie still starts from claim lines and keeps `IS NOT NULL` on Underwriting Year |
| 6 | x-003 | Filter / edge | 1 comment | Comment on `General Average Incurred Amount`: already restricted to general average lines; no extra `Interest` filter; group by `Currency Code` | GA years returned per currency with no extra filter | applied | partial: extra Interest filter gone, but no Currency Code grouping; still failing |
| 7 | x-027 | Ambiguity | 1 comment | Comment on `Line Kind`: values `Claim` and `Fee`; a "claim vs fee split" is one row per Line Kind and currency | Row shape matches (3 vs 6 rows today) | applied | still failing: Genie pivots kinds into columns (inferred from a truncated SQL excerpt); reclassified benchmark defect in plan 02 |
| 8 | x-035 | Synonym gap | 2 synonyms | Add synonyms "loss date", "date of loss" to `Loss Date` in claim_lines (Genie used claims_financials `Accident Date`) | Genie uses claim_lines `Loss Date` | applied | source fixed (claim_lines `Loss Date` used); still failing; Genie's final SELECT was truncated in the excerpt, so the remaining difference (likely a list vs the expected single count) is inferred; reclassified benchmark defect |
| 9 | x-036 | Filter / edge | 1 comment | Comment on claim_lines `Policy Number`: policies with no claim lines are found with a left join from policy_results `Has Claims = 'Yes'`, reporting both counts | Both counts returned | applied | still failing: Genie returns the one count the question asks for; reclassified benchmark defect |

### mv_marine_cargo_loss_ratio_participations

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 10 | b-014 | Synonym gap | 2 synonyms | Add synonyms "outstanding reserve", "reserve" to `Outstanding Claim` and "outstanding fee reserve" to `Outstanding Fees` (Genie used claims_financials `Outstanding Amount`) | Genie answers from participations | applied | still failing: Genie lists the asked claim refs + currency from claims_financials; expected adds amounts not asked for; reclassified benchmark defect |
| 11 | x-018 | Join issue | 1 comment | Comment on `Broker Claim Number`: participations are many per claim; aggregate participations per claim before joining claim financials | Totals match (0.99 of values today) | applied | still failing: Genie now aggregates participations per claim, but per claim and Currency Code (join condition inferred from a truncated SQL excerpt) |
| 12 | x-039 | Ambiguity | 1 comment | Comment on `Participation Incurred`: native currency; "most expensive claim" ranks within one currency unless the user names one | Same top claim as expected | applied | still failing: Genie ranks within currency as the comment says; the expected ranks a cross-currency sum; reclassified benchmark defect |

### mv_marine_cargo_loss_ratio_policy_premium

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 13 | b-022 | Synonym gap | 2 synonyms | Add synonyms "assured", "assureds", "named insured" to `Insured Name` (Genie used `Client Name` in policy_results) | Genie ranks Insured Name in policy_premium | applied | still failing: Genie uses policy_results `Insured Name` with USD premium |
| 14 | b-023 | Filter / edge | 1 comment | Comment on `Average Premium per Policy` and `Gross Written Premium`: native currency, always group by `Currency Code` | Currency column returned (values already match) | applied | b-023 fixed |

### mv_marine_cargo_loss_ratio_policy_results

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 15 | x-022 | Synonym gap | 2 synonyms | Add synonyms "month of inception", "inception month" to `Inception Month` (Genie truncated `Policy Inception Date`) and point "premium written" to policy_premium `Gross Written Premium` | Month dimension and premium source match | applied | still failing: Genie still truncates `Policy Inception Date` and uses USD premium |
| 16 | x-010, x-041, x-043 | Ambiguity | 1 comment | "Broker office" has no glossary term or column; the benchmark maps it to `Client Name`. First confirm with the owner that broker office = client (the Lloyd's broker office); if yes, add a comment and the synonym "broker office" to `Client Name` in policy_results, claims_financials, claim_lines and policy_premium (step 2 next) | Genie answers by Client Name instead of refusing | not applied | owner confirmation of broker office = Client Name still pending (unattended session cannot confirm); x-010, x-041, x-043 still failing |

### Glossary / UC Pages

| # | Question ids | Category | Ladder step | Change | Expected effect | Status | Outcome |
|---|---|---|---|---|---|---|---|
| 17 | x-010, x-041, x-043 | Ambiguity | 8 glossary | Only if #16 is confirmed and still failing: glossary term "broker office" in docs/semantics + draft UC Page | Term resolves to Client Name | not applied | condition not met (#16 not confirmed) |

### Agent (steps 9-10, exhaustion record required)

| # | Question ids | Category | Ladder step | Change | Exhaustion record | Status | Outcome |
|---|---|---|---|---|---|---|---|

None in this plan: no failure has an exhaustion record yet.

## Exhaustion records

```json
[]
```

## Reverts carried from the previous iteration

None (baseline).

## Benchmark defects (for the owner, not tuned)

The benchmark is frozen after the baseline; these are reported, not edited. Each is a tuning-split failure where Genie's result already contains the expected values or answers the question as asked.

| Question id | Category | Ladder step | Problem with the expectation |
|---|---|---|---|
| a-032 | Benchmark defect | none | Expected sums native-currency outstanding across currencies into one scalar (only valid because it is 0); Genie returns 0 per currency |
| a-040 | Benchmark defect | none | Expected result is empty; Genie's SQL is equivalent and also empty, but the grader returned NEEDS_REVIEW. Add `expected_answer` or accept on review |
| b-030 | Benchmark defect | none | Expected result is empty; Genie's answer is also empty (from policy_results), graded NEEDS_REVIEW |
| b-046 | Benchmark defect | none | Expected adds `Policy Count`, which the question does not ask for |
| b-048 | Benchmark defect | none | Expected adds `Policy Count`, not asked; Genie's loss ratio by line share matches |
| b-049 | Benchmark defect | none | Genie returns the premium, incurred and loss ratio asked for plus extra measures (it omits only the year column); the expectation is strict on columns |
| x-006 | Benchmark defect | none | Values match; Genie stacks the sources as rows, the expectation pivots them as columns |
| x-007 | Benchmark defect | none | Genie returns indemnity + fees as one paid total (what the question asks to reconcile); expected keeps them as separate columns |
| x-008 | Benchmark defect | none | Question says "(claim plus fees)"; Genie adds them, expected keeps separate columns |
| x-011 | Benchmark defect | none | Genie returns tied clients (RANK); expected picks one row |
| x-012 | Benchmark defect | none | Genie returns the USD incurred asked for; expected adds counts not asked for |
| x-020 | Benchmark defect | none | Genie returns the two dates asked for; expected adds participation and outstanding measures not asked for |
| x-024 | Benchmark defect | none | Genie lists differing policies (none, so 0 rows); expected returns counts. Both say "no" |
| x-025 | Benchmark defect | none | Genie returns the valuation date, FX basis and recency asked for; expected adds incurred and row-count measures |
| x-031 | Benchmark defect | none | Values match; Genie stacks sources as rows, expected uses columns |

Owner: consider asking for exact columns in these questions, or adding `expected_answer`, in a new benchmark version. Changing the benchmark resets the accuracy curve.

## Counts

35 tuning-split failures: Benchmark defect 15, Ambiguity 8, Filter / edge 6, Synonym gap 4, Join issue 2. Planned actions: 16 metric view actions (steps 1-2), 1 conditional glossary action (step 8), 0 agent actions.

Other notes for iteration 1: `Pass Rate` in mv_marine_cargo_loss_ratio_data_quality uses plain `/` and fails on empty slices (session 10a); switching it to `TRY_DIVIDE` (step 5) is a safe fix even though no tuning failure needs it now.
