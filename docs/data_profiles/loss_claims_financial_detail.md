# Profile: crb_we_di_uat.published.loss_claims_financial_detail

* Rows: 447 | Size: n/a (materialized view; DESCRIBE DETAIL has no size) | Files: n/a | Figures: exact
* Grain: one row per claim x participation x currency | Primary key: loss_claims_financial_detail_id (verified by pattern C: 0 duplicate rows) | Role: fact
* Update cadence: unknown (DESCRIBE HISTORY not supported: EXPECT_TABLE_NOT_VIEW, materialized view); refreshed by its pipeline

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| loss_claims_financial_detail_id | bigint | 0.000 | 447 | 1.000 | key | Stable surrogate for claim + participation + currency. |
| loss_claims_financial_detail_key | string | 0.000 | 447 | 1.000 | fk | sensitive (values withheld). Natural claim/participation/currency key. |
| claim_id | bigint | 0.000 | 223 | 0.499 | fk | Claim surrogate. |
| claim_movement_settlement_id | bigint | 0.000 | 447 | 1.000 | fk | Current source participation/currency movement surrogate. |
| claim_party_role_relationship_id | bigint | 0.000 | 447 | 1.000 | fk | Stable participation surrogate, not one global latest claim row. |
| currency_code | string | 0.000 | 3 | 0.007 | dimension | Native currency of this participation. |
| error_details | string | 0.000 | 1 | 0.002 | dimension | Empty for clean synthetic rows. |
| consistency_grade | string | 0.000 | 1 | 0.002 | dimension | High for clean rows. |
| incurred_claim | decimal(18,2) | 0.000 | 436 | 0.975 | measure | Incurred claim, native currency, reconstructed at participation grain |
| incurred_medical | decimal(18,2) | 0.000 | 1 | 0.002 | measure | Incurred medical, native currency, reconstructed at participation grain |
| incurred_expense | decimal(18,2) | 0.000 | 81 | 0.181 | measure | Incurred expense, native currency, reconstructed at participation grain |
| incurred_total | decimal(18,2) | 0.000 | 447 | 1.000 | measure | Incurred total, native currency, reconstructed at participation grain |
| paid_claim | decimal(18,2) | 0.000 | 436 | 0.975 | measure | Paid claim, native currency, reconstructed at participation grain |
| paid_medical | decimal(18,2) | 0.000 | 1 | 0.002 | measure | Paid medical, native currency, reconstructed at participation grain |
| paid_expense | decimal(18,2) | 0.000 | 78 | 0.174 | measure | Paid expense, native currency, reconstructed at participation grain |
| paid_total | decimal(18,2) | 0.000 | 447 | 1.000 | measure | Paid total, native currency, reconstructed at participation grain |
| outstanding_claim | decimal(18,2) | 0.000 | 5 | 0.011 | measure | Outstanding claim, native currency, reconstructed at participation grain |
| outstanding_medical | decimal(18,2) | 0.000 | 1 | 0.002 | measure | Outstanding medical, native currency, reconstructed at participation grain |
| outstanding_expense | decimal(18,2) | 0.000 | 3 | 0.007 | measure | Outstanding expense, native currency, reconstructed at participation grain |
| outstanding_total | decimal(18,2) | 0.000 | 5 | 0.011 | measure | Outstanding total, native currency, reconstructed at participation grain |
| recovered_claim | decimal(18,2) | 0.000 | 1 | 0.002 | measure | Recovered claim, native currency, reconstructed at participation grain |
| recovered_medical | decimal(18,2) | 0.000 | 1 | 0.002 | measure | Recovered medical, native currency, reconstructed at participation grain |
| recovered_expense | decimal(18,2) | 0.000 | 1 | 0.002 | measure | Recovered expense, native currency, reconstructed at participation grain |
| recovered_total | decimal(18,2) | 0.000 | 1 | 0.002 | measure | Recovered total, native currency, reconstructed at participation grain |
| is_inconsistent | boolean | 0.000 | 1 | 0.002 | dimension | False for clean fixture rows. |
| is_current | boolean | 0.000 | 1 | 0.002 | dimension | True for the latest valuation of EVERY participation/currency, not one row per claim. |
| valued_as_of | date | 0.000 | 1 | 0.002 | date | Valuation date of the current rebuild. |
| etl_updated_date | timestamp | 0.000 | 1 | 0.002 | date | Publication time. |

## Value distributions
* `incurred_claim`: min 0.00, max 12000000.00, avg 54916.57
* `incurred_expense`: min 0.00, max 6000.00, avg 271.33
* `incurred_total`: min 0.00, max 12006000.00, avg 55187.91
* `paid_claim`: min 0.00, max 12000000.00, avg 54764.45
* `paid_expense`: min 0.00, max 6000.00, avg 266.86
* `paid_total`: min 0.00, max 12006000.00, avg 55031.31
* `outstanding_claim`: min 0.00, max 29400.00, avg 152.13
* `outstanding_expense`: min 0.00, max 600.00, avg 4.47
* `outstanding_total`: min 0.00, max 30000.00, avg 156.60
* `incurred_medical`, `paid_medical`, `outstanding_medical`, `recovered_*`: all 0.00 (min = max = 0)
* `valued_as_of`: min = max 2026-12-10
* `currency_code` values: USD (167), GBP (154), EUR (126)
* `outstanding_total` values: 0.00 (443), 30000.00 (1), 12000.00 (1), 20000.00 (1), 8000.00 (1)
* Constant columns (1 distinct value): `error_details`, `consistency_grade`, `incurred_medical`, `paid_medical`, `outstanding_medical`, `recovered_claim`, `recovered_medical`, `recovered_expense`, `recovered_total`, `is_inconsistent`, `is_current`, `valued_as_of`, `etl_updated_date`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| claim_id | crb_we_di_uat.published.loss_claims.claim_id | 0.0000 | many_to_one |
| currency_code | crb_we_di_uat.raw.fx_rates.currency_code | 0.0000 | many_to_many (use the as-of lookup: currency_code + rate_type + latest effective_date <= valued_as_of) |

## Coded values
* `currency_code`: USD (167), GBP (154), EUR (126) - ISO 4217
* `error_details`: empty string (447)
* `consistency_grade`: High (447)

## Lineage
upstream_tables 2, downstream_tables 0, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 2, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 2 distinct query shapes)

## Data quality flags
* All `recovered_*` columns are 0 in every row: gross and net incurred are identical in this data, so a net measure cannot be distinguished from gross here.
* Amounts are native currency (3 currencies); convert with fx_rates before summing across currencies.
* `is_current` is true on every row (one valuation only); multiple rows per claim (up to 4) are participations/currencies, not history.

## Materialization signals
* multi_join (Loss Ratio needs premium + this table + fx_rates, docs/research/02_kpi_definitions.md)
* fan_out (many_to_many currency_code = currency_code to fx_rates without the as-of rule)
