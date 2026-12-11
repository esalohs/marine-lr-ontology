# Tuning iteration 0: baseline

| Metric | Value |
|---|---|
| Eval run | 01f1f5898fa510b2b318b5d2a97dd11f |
| Started | 2026-12-11T17:37:39+00:00 |
| Tuning accuracy | 68.2% (75/110) |
| Holdout accuracy | 75.0% (24/32) |
| Next plan | docs/tuning/tuning_plan_01.md |
| Asymptote reached | no |
| Stop rule | 0 tuning plan(s) applied; the stop rule needs at least 3 |
| Last deltas (pp) | [] |
| Holdout gap (pp) | 0.0 |

## Changes

_None._

## Tuning failures

Holdout failures are not listed.

| ID | Question | SQL succeeded | Unit mismatch | Needs review | Error |
|---|---|---|---|---|---|
| x-027 | How is incurred split between claim and fee lines by currency, compared with paid indemnity versus paid fees in Eclipse? | yes | no | no |  |
| x-003 | Which underwriting years carry general average losses, and what was the loss ratio in those years? | yes | no | no |  |
| x-041 | By broker office, compare USD paid losses with paid amounts in original currency from the claim financials. | yes | no | no |  |
| x-022 | Month by month of policy inception, show premium written and the USD incurred loss on those policies. | yes | no | no |  |
| a-023 | What percentage of gross incurred has been recovered, in USD? | yes | no | no |  |
| a-013 | What are the claim lines, kind and interest for policy 91001M24? | yes | no | no |  |
| x-011 | Which client has the most claims still open, and what is that client's loss ratio? | yes | no | no |  |
| a-032 | What is the outstanding on claims in litigation? (zero or none if there are no litigated claims) | yes | no | no |  |
| x-016 | Show the paid loss ratio by underwriting year together with the settled amounts on the claim lines by currency. | yes | no | no |  |
| x-031 | How many open claims does each source report: claim lines, claim financials and Eclipse? | yes | no | no |  |
| x-025 | At what valuation date and FX basis are the USD loss figures stated, and how current are the claim financials compare... | yes | no | no |  |
| x-035 | Are there claims whose loss date falls before the policy's inception date? | yes | no | no |  |
| x-008 | Compare outstanding reserves by currency across participations (claim plus fees), claim financials and claim lines. | yes | no | no |  |
| x-039 | For the single most expensive claim in Eclipse, list its participations with status and accident date from the claim ... | yes | no | no |  |
| b-014 | Closed claims that still carry an outstanding reserve: list claim references and currency | yes | no | no |  |
| b-022 | Top 10 assureds by gross premium for underwriting year 2025 | yes | no | no |  |
| x-024 | Are there policies whose inception or expiry date in the loss ratio results differs from the policy system? | yes | no | no |  |
| x-010 | For each broker office, show policies written, premium, number of claims and loss ratio. | no | no | no |  |
| x-043 | By broker office, how do USD outstanding losses compare with the outstanding amounts on the claim lines in original c... | no | no | no |  |
| x-020 | For every claim still open, when did Eclipse last record a movement and as of when are the claim financials valued? | yes | no | no |  |
| x-036 | How many policies are flagged as having claims in the loss ratio results but have no claim lines? | yes | no | no |  |
| b-048 | Loss ratio by hereto line share | yes | no | no |  |
| x-033 | Using only USD-denominated claims, what is net incurred after recoveries as a share of USD premium by underwriting year? | yes | no | no |  |
| x-002 | By underwriting year, show incurred loss in USD next to the native-currency incurred on the claim lines, split by cur... | yes | no | no |  |
| b-049 | Underwriting year 2026 loss ratio, where policies have little or no premium earned yet | yes | no | no |  |
| a-031 | Gross incurred per policy in USD, for policies with closed claims only, top 10 | yes | no | no |  |
| x-032 | What share of gross incurred has been recovered in each underwriting year, and what loss ratio did that year report? | yes | no | no |  |
| b-023 | What is the average premium per policy by underwriting year? | yes | no | no |  |
| x-012 | What is the USD incurred loss on policies that have at least one claim in litigation? | yes | no | no |  |
| a-040 | Which assertion names have any failures? | yes | no | yes |  |
| x-007 | By currency, does paid indemnity plus paid fees from the Eclipse participations reconcile to paid in the claim financ... | yes | no | no |  |
| x-006 | Do the claim lines, the claim financials and the Eclipse participations agree on how many claims are open and closed? | yes | no | no |  |
| b-046 | What is the as at date of the loss figures and which FX rate type was used to convert to USD? | yes | no | no |  |
| b-030 | Policies with zero or missing gross premium | yes | no | yes |  |
| x-018 | For each insured party on the claims, how many Eclipse participations are there and what is the net incurred? | yes | no | no |  |
