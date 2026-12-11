# Data Model Summary — marine_cargo_loss_ratio

All 15 source tables are under 10M rows, so every figure is exact (no sampling). Grain checks (pattern C) and join checks (patterns D, D2, G) ran on the full tables. Source: session 04, build run 181874387753600.

## Tables
| table | rows | grain | primary_key | role | profile |
|---|---|---|---|---|---|
| crb_we_di_uat.published.claim_policy | 219 | one row per policy | claim_policy_id | dimension | [claim_policy](claim_policy.md) |
| crb_we_di_uat.published.claims_stats_claim_lines | 449 | one row per claim x kind x interest x currency | broker_claim_number, kind, interest, currency_code | fact | [claims_stats_claim_lines](claims_stats_claim_lines.md) |
| crb_we_di_uat.published.claims_stats_policy_summary | 219 | one row per policy at the valuation date | policy_number | fact | [claims_stats_policy_summary](claims_stats_policy_summary.md) |
| crb_we_di_uat.published.contract_check_results | 54 | one row per check run x table x check | run_id, table_name, check_name | other (pipeline audit) | [contract_check_results](contract_check_results.md) |
| crb_we_di_uat.published.loss_claims | 223 | one row per claim | claim_id | dimension | [loss_claims](loss_claims.md) |
| crb_we_di_uat.published.loss_claims_financial_detail | 447 | one row per claim x participation x currency | loss_claims_financial_detail_id | fact | [loss_claims_financial_detail](loss_claims_financial_detail.md) |
| crb_we_di_uat.published.report_parse_results | 4 | one row per report scenario | scenario | other (pipeline audit) | [report_parse_results](report_parse_results.md) |
| crb_we_di_uat.published.test_results | 2007 | one row per test run x category x scenario x assertion | run_id, category, scenario, check_name | other (pipeline audit) | [test_results](test_results.md) |
| crb_we_di_uat.raw.client_party | 48 | one row per party name variant | party_id | dimension | [client_party](client_party.md) |
| crb_we_di_uat.raw.eclipse_loss | 4553 | one row per Eclipse loss movement | LossId | fact | [eclipse_loss](eclipse_loss.md) |
| crb_we_di_uat.raw.fx_rates | 30312 | one row per currency x rate type x day | currency_code, rate_type, effective_date | dimension | [fx_rates](fx_rates.md) |
| crb_we_di_uat.raw.pas_policy | 219 | one row per PAS policy | policy_id | dimension | [pas_policy](pas_policy.md) |
| crb_we_di_uat.transform.int__eclipse_claims_rebuilt | 670 | one row per claim x interest x currency | BrokerClaimNumber, interest, CurrencyCode | fact | [int__eclipse_claims_rebuilt](int__eclipse_claims_rebuilt.md) |
| crb_we_di_uat.transform.int__eclipse_participations_rebuilt | 447 | one row per claim participation | part_id | fact | [int__eclipse_participations_rebuilt](int__eclipse_participations_rebuilt.md) |
| crb_we_di_uat.transform.stg__eclipse_loss | 4471 | one row per Eclipse loss movement (staged) | LossId | fact | [stg__eclipse_loss](stg__eclipse_loss.md) |

## Entity-relationship diagram
```mermaid
erDiagram
  PAS_POLICY ||--|| CLAIM_POLICY : "policy_id = pas_policy_id"
  PAS_POLICY ||--|| CLAIMS_STATS_POLICY_SUMMARY : "policy_number = policy_number"
  CLAIM_POLICY ||--o{ LOSS_CLAIMS : "claim_policy_id = claim_policy_id"
  CLIENT_PARTY ||--o{ LOSS_CLAIMS : "party_id = client_party_id"
  LOSS_CLAIMS ||--|{ LOSS_CLAIMS_FINANCIAL_DETAIL : "claim_id = claim_id"
  CLAIMS_STATS_POLICY_SUMMARY ||--o{ CLAIMS_STATS_CLAIM_LINES : "policy_number = policy_number"
  LOSS_CLAIMS ||--|{ CLAIMS_STATS_CLAIM_LINES : "broker_claim_number = broker_claim_number"
  PAS_POLICY ||--o{ ECLIPSE_LOSS : "policy_id = PASPolicyId"
  LOSS_CLAIMS ||--o{ ECLIPSE_LOSS : "broker_claim_number = BrokerClaimNumber"
  ECLIPSE_LOSS ||--o| STG_ECLIPSE_LOSS : "LossId = LossId"
  LOSS_CLAIMS ||--|{ INT_ECLIPSE_CLAIMS_REBUILT : "broker_claim_number = BrokerClaimNumber"
  PAS_POLICY ||--o{ INT_ECLIPSE_CLAIMS_REBUILT : "policy_number = PolicyNumber"
  LOSS_CLAIMS ||--|{ INT_ECLIPSE_PARTICIPATIONS_REBUILT : "broker_claim_number = broker_claim_number"
  FX_RATES }o--o{ LOSS_CLAIMS_FINANCIAL_DETAIL : "currency_code (as-of lookup)"
```

## Joins
| left | right | keys | verified_cardinality | orphan_rate | query_used |
|---|---|---|---|---|---|
| crb_we_di_uat.published.loss_claims | crb_we_di_uat.published.claim_policy | claim_policy_id = claim_policy_id | many_to_one | 0.0000 | WITH l AS (SELECT `claim_policy_id` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims GROUP BY `claim_policy_id`), r AS (SELECT `claim_policy_id` AS k, count(*) AS n FROM crb_we_di_uat.published.claim_policy GROUP BY `claim_policy_id`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.published.loss_claims | crb_we_di_uat.raw.client_party | client_party_id = party_id | many_to_one | 0.0000 | WITH l AS (SELECT `client_party_id` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims GROUP BY `client_party_id`), r AS (SELECT `party_id` AS k, count(*) AS n FROM crb_we_di_uat.raw.client_party GROUP BY `party_id`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.published.loss_claims_financial_detail | crb_we_di_uat.published.loss_claims | claim_id = claim_id | many_to_one | 0.0000 | WITH l AS (SELECT `claim_id` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims_financial_detail GROUP BY `claim_id`), r AS (SELECT `claim_id` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims GROUP BY `claim_id`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.published.claim_policy | crb_we_di_uat.raw.pas_policy | pas_policy_id = policy_id | one_to_one | 0.0000 | WITH l AS (SELECT `pas_policy_id` AS k, count(*) AS n FROM crb_we_di_uat.published.claim_policy GROUP BY `pas_policy_id`), r AS (SELECT `policy_id` AS k, count(*) AS n FROM crb_we_di_uat.raw.pas_policy GROUP BY `policy_id`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.published.claim_policy | crb_we_di_uat.raw.pas_policy | policy_number = policy_number | one_to_one | 0.0000 | WITH l AS (SELECT `policy_number` AS k, count(*) AS n FROM crb_we_di_uat.published.claim_policy GROUP BY `policy_number`), r AS (SELECT `policy_number` AS k, count(*) AS n FROM crb_we_di_uat.raw.pas_policy GROUP BY `policy_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.published.claims_stats_policy_summary | crb_we_di_uat.raw.pas_policy | policy_number = policy_number | one_to_one | 0.0000 | WITH l AS (SELECT `policy_number` AS k, count(*) AS n FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY `policy_number`), r AS (SELECT `policy_number` AS k, count(*) AS n FROM crb_we_di_uat.raw.pas_policy GROUP BY `policy_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.published.claims_stats_claim_lines | crb_we_di_uat.published.claims_stats_policy_summary | policy_number = policy_number | many_to_one | 0.0000 | WITH l AS (SELECT `policy_number` AS k, count(*) AS n FROM crb_we_di_uat.published.claims_stats_claim_lines GROUP BY `policy_number`), r AS (SELECT `policy_number` AS k, count(*) AS n FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY `policy_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.published.claims_stats_claim_lines | crb_we_di_uat.published.loss_claims | broker_claim_number = broker_claim_number | many_to_one | 0.0000 | WITH l AS (SELECT `broker_claim_number` AS k, count(*) AS n FROM crb_we_di_uat.published.claims_stats_claim_lines GROUP BY `broker_claim_number`), r AS (SELECT `broker_claim_number` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims GROUP BY `broker_claim_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.raw.eclipse_loss | crb_we_di_uat.raw.pas_policy | PASPolicyId = policy_id | many_to_one | 0.0000 | WITH l AS (SELECT `PASPolicyId` AS k, count(*) AS n FROM crb_we_di_uat.raw.eclipse_loss GROUP BY `PASPolicyId`), r AS (SELECT `policy_id` AS k, count(*) AS n FROM crb_we_di_uat.raw.pas_policy GROUP BY `policy_id`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.raw.eclipse_loss | crb_we_di_uat.raw.pas_policy | PolicyNumber = policy_number | many_to_one | 0.0000 | WITH l AS (SELECT `PolicyNumber` AS k, count(*) AS n FROM crb_we_di_uat.raw.eclipse_loss GROUP BY `PolicyNumber`), r AS (SELECT `policy_number` AS k, count(*) AS n FROM crb_we_di_uat.raw.pas_policy GROUP BY `policy_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.raw.eclipse_loss | crb_we_di_uat.published.loss_claims | BrokerClaimNumber = broker_claim_number | many_to_one | 0.0180 | WITH l AS (SELECT `BrokerClaimNumber` AS k, count(*) AS n FROM crb_we_di_uat.raw.eclipse_loss GROUP BY `BrokerClaimNumber`), r AS (SELECT `broker_claim_number` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims GROUP BY `broker_claim_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.raw.eclipse_loss | crb_we_di_uat.raw.client_party | GlobalClientId = global_party_id | many_to_many | 0.0000 | WITH l AS (SELECT `GlobalClientId` AS k, count(*) AS n FROM crb_we_di_uat.raw.eclipse_loss GROUP BY `GlobalClientId`), r AS (SELECT `global_party_id` AS k, count(*) AS n FROM crb_we_di_uat.raw.client_party GROUP BY `global_party_id`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.transform.stg__eclipse_loss | crb_we_di_uat.raw.eclipse_loss | LossId = LossId | one_to_one | 0.0000 | WITH l AS (SELECT `LossId` AS k, count(*) AS n FROM crb_we_di_uat.transform.stg__eclipse_loss GROUP BY `LossId`), r AS (SELECT `LossId` AS k, count(*) AS n FROM crb_we_di_uat.raw.eclipse_loss GROUP BY `LossId`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.transform.int__eclipse_claims_rebuilt | crb_we_di_uat.published.loss_claims | BrokerClaimNumber = broker_claim_number | many_to_one | 0.0000 | WITH l AS (SELECT `BrokerClaimNumber` AS k, count(*) AS n FROM crb_we_di_uat.transform.int__eclipse_claims_rebuilt GROUP BY `BrokerClaimNumber`), r AS (SELECT `broker_claim_number` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims GROUP BY `broker_claim_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.transform.int__eclipse_claims_rebuilt | crb_we_di_uat.raw.pas_policy | PolicyNumber = policy_number | many_to_one | 0.0000 | WITH l AS (SELECT `PolicyNumber` AS k, count(*) AS n FROM crb_we_di_uat.transform.int__eclipse_claims_rebuilt GROUP BY `PolicyNumber`), r AS (SELECT `policy_number` AS k, count(*) AS n FROM crb_we_di_uat.raw.pas_policy GROUP BY `policy_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.transform.int__eclipse_participations_rebuilt | crb_we_di_uat.published.loss_claims | broker_claim_number = broker_claim_number | many_to_one | 0.0000 | WITH l AS (SELECT `broker_claim_number` AS k, count(*) AS n FROM crb_we_di_uat.transform.int__eclipse_participations_rebuilt GROUP BY `broker_claim_number`), r AS (SELECT `broker_claim_number` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims GROUP BY `broker_claim_number`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.published.loss_claims_financial_detail | crb_we_di_uat.raw.fx_rates | currency_code = currency_code | many_to_many | 0.0000 | WITH l AS (SELECT `currency_code` AS k, count(*) AS n FROM crb_we_di_uat.published.loss_claims_financial_detail GROUP BY `currency_code`), r AS (SELECT `currency_code` AS k, count(*) AS n FROM crb_we_di_uat.raw.fx_rates GROUP BY `currency_code`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |
| crb_we_di_uat.raw.eclipse_loss | crb_we_di_uat.raw.fx_rates | CurrencyCode = currency_code | many_to_many | 0.0000 | WITH l AS (SELECT `CurrencyCode` AS k, count(*) AS n FROM crb_we_di_uat.raw.eclipse_loss GROUP BY `CurrencyCode`), r AS (SELECT `currency_code` AS k, count(*) AS n FROM crb_we_di_uat.raw.fx_rates GROUP BY `currency_code`) SELECT max(l.n) AS max_left_rows_per_key, max(r.n) AS max_right_rows_per_key, count(*) AS matched_keys FROM l JOIN r ON l.k = r.k |

### Pattern G detail and unreferenced right keys (pattern D2)
| left -> right (keys) | max_left_rows_per_key | max_right_rows_per_key | matched_keys | orphan_rows | unreferenced right keys |
|---|---|---|---|---|---|
| loss_claims -> claim_policy (claim_policy_id) | 4 | 1 | 209 | 0 | 10 / 219 (0.0457) |
| loss_claims -> client_party (client_party_id = party_id) | 16 | 1 | 43 | 0 | 5 / 48 (0.1042) |
| loss_claims_financial_detail -> loss_claims (claim_id) | 4 | 1 | 223 | 0 | 0 / 223 (0.0) |
| claim_policy -> pas_policy (pas_policy_id = policy_id) | 1 | 1 | 219 | 0 | 0 / 219 (0.0) |
| claim_policy -> pas_policy (policy_number) | 1 | 1 | 219 | 0 | 0 / 219 (0.0) |
| claims_stats_policy_summary -> pas_policy (policy_number) | 1 | 1 | 219 | 0 | 0 / 219 (0.0) |
| claims_stats_claim_lines -> claims_stats_policy_summary (policy_number) | 8 | 1 | 209 | 0 | 10 / 219 (0.0457) |
| claims_stats_claim_lines -> loss_claims (broker_claim_number) | 4 | 1 | 223 | 0 | 0 / 223 (0.0) |
| eclipse_loss -> pas_policy (PASPolicyId = policy_id) | 86 | 1 | 209 | 0 | 10 / 219 (0.0457) |
| eclipse_loss -> pas_policy (PolicyNumber = policy_number) | 86 | 1 | 209 | 0 | 10 / 219 (0.0457) |
| eclipse_loss -> loss_claims (BrokerClaimNumber) | 40 | 1 | 223 | 82 | 0 / 223 (0.0) |
| eclipse_loss -> client_party (GlobalClientId = global_party_id) | 342 | 2 | 43 | 0 | 4 / 47 (0.0851) |
| stg__eclipse_loss -> eclipse_loss (LossId) | 1 | 1 | 4471 | 0 | 82 / 4553 (0.0180) |
| int__eclipse_claims_rebuilt -> loss_claims (BrokerClaimNumber) | 6 | 1 | 223 | 0 | 0 / 223 (0.0) |
| int__eclipse_claims_rebuilt -> pas_policy (PolicyNumber) | 12 | 1 | 209 | 0 | 10 / 219 (0.0457) |
| int__eclipse_participations_rebuilt -> loss_claims (broker_claim_number) | 4 | 1 | 223 | 0 | 0 / 223 (0.0) |
| loss_claims_financial_detail -> fx_rates (currency_code) | 167 | 10104 | 3 | 0 | 0 / 3 (0.0) |
| eclipse_loss -> fx_rates (CurrencyCode) | 1689 | 10104 | 3 | 0 | 0 / 3 (0.0) |

Notes for synthesis:
* The fx_rates joins are many_to_many on `currency_code` alone. Use them only as an as-of lookup: `currency_code` + one `rate_type` (ECLIPSE default) + latest `effective_date` on or before the valuation date. (currency_code, rate_type, effective_date) is unique (pattern C), so that lookup returns at most one row, but this as-of form was not run as a pattern G query. Do not set `rely.at_most_one_match` on a plain `currency_code` join.
* `client_party.global_party_id` is not unique (47 values, 48 rows). Join on `loss_claims.client_party_id = party_id` instead of the Eclipse `GlobalClientId`.
* The 82 eclipse_loss rows with no loss_claims match are the same 82 rows left out of stg__eclipse_loss (raw has 227 broker claim numbers, stg and loss_claims have 223). loss_claims says short-form duplicates are excluded.
* The 10 policies with no claims (nil-claim policies) are in pas_policy, claim_policy and claims_stats_policy_summary (claims_count = 0). Keep them in the premium denominator: put premium measures on the policy grain and do not inner-join claims.

## Materialization candidates
| table_or_join | signals | suggested dimensions | note |
|---|---|---|---|
| Loss Ratio: pas_policy (premium) + loss_claims_financial_detail -> loss_claims -> claim_policy -> pas_policy + fx_rates | multi_join, fan_out | policy inception year, client_name, currency_code | needs 4+ tables, with premium at policy grain and losses at participation grain. Aggregate losses per policy before joining premium. claims_stats_policy_summary already does this per policy in USD |
| crb_we_di_uat.raw.fx_rates | hot_table, multi_join, fan_out, filter_columns | currency_code, rate_type | small (30312 rows); as-of lookup |
| crb_we_di_uat.raw.pas_policy | hot_table, multi_join, fan_out (one side, up to 86 rows per key from eclipse_loss) | client_name, currency_code | premium denominator; sum it at policy grain only |
| crb_we_di_uat.transform.stg__eclipse_loss | hot_table, filter_columns | interest, mv_id | signed movement rows; use the rebuilt tables for balances |
| crb_we_di_uat.published.report_parse_results | hot_table | — | pipeline audit table, not a metric source |
| crb_we_di_uat.published.loss_claims (one side of 5 many_to_one joins) | fan_out | claim_status_code, accident_date | claim counts must use count(DISTINCT) through any fact |
| crb_we_di_uat.published.claims_stats_policy_summary | multi_join, fan_out (one side of claim_lines, up to 8 rows per key) | policy_inception, client_name | recompute loss_ratio as sum(incurred_usd) / sum(gross_premium_usd); never average `loss_ratio` |

No table is over 10M rows (no `large_table` signal).

## Data quality flags
| table | column | issue | impact on metric views |
|---|---|---|---|
| loss_claims_financial_detail, eclipse_loss, stg__eclipse_loss | recovered_* / Recovery* | always 0 | gross = net incurred in this data; a net measure cannot be told apart from gross |
| pas_policy, claims_stats_policy_summary | gross_premium / gross_premium_usd | written premium only; no earned or deposit/adjustment split | premium denominators are a proxy (see docs/research/02_kpi_definitions.md) |
| loss_claims, eclipse_loss | cause_of_loss_code, ClaimType | constant (CARGO_DAMAGE / Cargo) | cannot flag general average. Candidates are `interest = 'general average'` (claims_stats_claim_lines: 1 line; int__eclipse_claims_rebuilt: 223 rows) or `ClaimDescription = 'General average contribution'` (14 raw rows); the rule is not confirmed |
| raw.fx_rates | effective_date | max 2026-11-30, before the 2026-12-10 valuation date | exact-date FX joins miss; use as-of |
| raw.eclipse_loss | BrokerClaimNumber | 82 rows (0.0180) orphan to loss_claims | use stg__eclipse_loss or the rebuilt tables, which drop them |
| raw.client_party | global_party_id | not unique (47 / 48) | many_to_many when joined on global id |
| financial / claim lines / rebuilt tables | amounts | native currency across USD, GBP, EUR | convert before summing across currencies |
| raw.eclipse_loss, stg__eclipse_loss | PaidIndemnity, TotalIncurred, PaidFees | signed incremental movements | summing rows is not a balance; use rebuilt tables |
| loss_claims | claimant_name, litigation_description, error_details | always null | leave out of dimensions |
| test_results | category | comment and data disagree | audit table only |

## Not available
* `DESCRIBE HISTORY` on the 8 materialized views (claim_policy, claims_stats_claim_lines, claims_stats_policy_summary, loss_claims, loss_claims_financial_detail, int__eclipse_claims_rebuilt, int__eclipse_participations_rebuilt, stg__eclipse_loss): EXPECT_TABLE_NOT_VIEW. Their update cadence is unknown; each pipeline refreshes them.
* `DESCRIBE DETAIL` size/files: not returned for materialized views.
* Usage join/filter column extraction: skipped for 12 tables (fewer than 5 distinct query shapes). It ran for fx_rates, pas_policy and stg__eclipse_loss.
* Lineage and usage system tables were readable. Counts only.
