# Profile: crb_we_di_uat.raw.pas_policy

* Rows: 219 | Size: 4113 | Files: 1 | Figures: exact
* Grain: one row per PAS policy | Primary key: policy_id (verified by pattern C: 0 duplicate rows); policy_number is also unique (219 distinct) | Role: dimension
* Update cadence: static / ad hoc batch load (2 data commits: CREATE OR REPLACE TABLE, WRITE), last write 2026-12-10 21:15:32 (DESCRIBE HISTORY)

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| policy_id | int | 0.000 | 219 | 1.000 | key | Synthetic PAS policy identifier. |
| policy_number | string | 0.000 | 219 | 1.000 | key | Canonical policy/programme-year reference. |
| inception | date | 0.000 | 6 | 0.027 | date | Policy inception date. |
| expiration | date | 0.000 | 6 | 0.027 | date | Inclusive expiry date. |
| insured_name | string | 0.000 | 44 | 0.201 | text | sensitive (values withheld). Fictional insured entity, not the broker office. |
| client_name | string | 0.000 | 4 | 0.018 | dimension | Client/broker office to print in the report header. |
| risk_covered | string | 0.000 | 1 | 0.005 | dimension | Risk description (CARGO INTERNATIONAL). |
| hereto_share_pct | decimal(9,4) | 0.000 | 1 | 0.005 | measure | HERETO share printed from this policy, never a user header override. |
| gross_premium | decimal(19,4) | 0.000 | 3 | 0.014 | measure | Synthetic written premium in currency_code, for fixture ratio tests. |
| currency_code | string | 0.000 | 1 | 0.005 | dimension | Native premium currency. |

## Value distributions
* `policy_id`: min 12021, max 500199
* `inception`: min 2021-01-01, max 2026-01-01
* `expiration`: min 2021-12-31, max 2026-12-31
* `hereto_share_pct`: min = max 100.0000
* `gross_premium`: min 500000.0000, max 25000000.0000, avg 621004.57
* `inception` values: 2025-01-01 (44), 2023-01-01 (44), 2024-01-01 (44), 2022-01-01 (43), 2021-01-01 (42), 2026-01-01 (2)
* `expiration` values: 2025-12-31 (44), 2023-12-31 (44), 2024-12-31 (44), 2022-12-31 (43), 2021-12-31 (42), 2026-12-31 (2)
* `client_name` values: WTW Brokers London (204), WTW Brokers Singapore (5), Various (5), WTW Brokers Hong Kong (5)
* `gross_premium` values: 500000.0000 (214), 1000000.0000 (4), 25000000.0000 (1)
* Constant columns (1 distinct value): `risk_covered`, `hereto_share_pct`, `currency_code`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| policy_id (referenced) | from crb_we_di_uat.published.claim_policy.pas_policy_id | unreferenced 0.0000 | one_to_one (as right side) |
| policy_number (referenced) | from crb_we_di_uat.published.claim_policy.policy_number | unreferenced 0.0000 | one_to_one (as right side) |
| policy_number (referenced) | from crb_we_di_uat.published.claims_stats_policy_summary.policy_number | unreferenced 0.0000 | one_to_one (as right side) |
| policy_id (referenced) | from crb_we_di_uat.raw.eclipse_loss.PASPolicyId | unreferenced 0.0457 | many_to_one (as right side) |
| policy_number (referenced) | from crb_we_di_uat.raw.eclipse_loss.PolicyNumber | unreferenced 0.0457 | many_to_one (as right side) |
| policy_number (referenced) | from crb_we_di_uat.transform.int__eclipse_claims_rebuilt.PolicyNumber | unreferenced 0.0457 | many_to_one (as right side) |

## Coded values
* `currency_code`: USD (219) - native premium currency per comment

## Lineage
upstream_tables 0, downstream_tables 4, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 10, users_30d 1.
Common join columns: currency_code, policy_number; common filter columns: client_name, currency_code, hereto_share_pct, insured_name, policy_number, risk_covered (from 10 sampled statements, 7 distinct shapes).

## Data quality flags
* 10 of 219 policies (0.0457) have no claim rows (not referenced by eclipse_loss or int__eclipse_claims_rebuilt): nil-claim policies; they still carry premium.
* `gross_premium` is written premium (per comment); no earned or deposit/adjustment split exists (see docs/research/02_kpi_definitions.md).

## Materialization signals
* multi_join (Loss Ratio needs premium + financial detail + fx_rates, docs/research/02_kpi_definitions.md)
* fan_out (one side of eclipse_loss PASPolicyId = policy_id / PolicyNumber = policy_number; up to 86 rows per key)
* fan_out (one side of int__eclipse_claims_rebuilt PolicyNumber = policy_number; up to 12 rows per key)
* hot_table (queries_30d 10, top ceil(15/4) by usage)
* filter_columns (categorical): client_name, currency_code (insured_name is sensitive; risk_covered and hereto_share_pct are constant)
