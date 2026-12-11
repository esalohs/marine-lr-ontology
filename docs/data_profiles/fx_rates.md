# Profile: crb_we_di_uat.raw.fx_rates

* Rows: 30312 | Size: 26484 | Files: 8 | Figures: exact
* Grain: one row per currency x rate type x day | Primary key: currency_code, rate_type, effective_date (verified by pattern C: 0 duplicate rows) | Role: dimension
* Update cadence: static / ad hoc batch load (2 data commits: CREATE OR REPLACE TABLE, WRITE), last write 2026-12-10 21:15:37 (DESCRIBE HISTORY)

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| currency_code | string | 0.000 | 3 | 0.000 | key | ISO source currency; reporting currency is USD. |
| rate_type | string | 0.000 | 4 | 0.000 | key | ECLIPSE/CRRNT/AVG/CLOSE; ECLIPSE is the report default. |
| effective_date | date | 0.000 | 2526 | 0.083 | key | Daily rate date; choose latest on/before as_at. |
| rate_to_usd | decimal(19,8) | 0.000 | 9 | 0.000 | measure | USD per one native currency unit. |

## Value distributions
* `effective_date`: min 2020-01-01, max 2026-11-30
* `rate_to_usd`: min 1.00000000, max 1.27254000, avg 1.12
* `currency_code` values: USD (10104), GBP (10104), EUR (10104)
* `rate_type` values: ECLIPSE (7578), CLOSE (7578), CRRNT (7578), AVG (7578)
* `rate_to_usd` values: 1.00000000 (10104), 1.08782000 (2526), 1.09000000 (2526), 1.09218000 (2526), 1.27000000 (2526), 1.26746000 (2526), 1.09109000 (2526), 1.27254000 (2526), 1.27127000 (2526)

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| currency_code (referenced) | from crb_we_di_uat.published.loss_claims_financial_detail.currency_code | unreferenced 0.0000 | many_to_many (as right side) |
| currency_code (referenced) | from crb_we_di_uat.raw.eclipse_loss.CurrencyCode | unreferenced 0.0000 | many_to_many (as right side) |

A join on `currency_code` alone is many_to_many. The intended join is an as-of lookup: `currency_code` plus one `rate_type` (ECLIPSE by default) plus the latest `effective_date` on or before the valuation date; the grain test above makes that lookup return at most one row.

## Coded values
* `currency_code`: USD (10104), GBP (10104), EUR (10104) - ISO 4217 per comment
* `rate_type`: ECLIPSE (7578), CLOSE (7578), CRRNT (7578), AVG (7578) - ECLIPSE is the report default per comment; others: meaning not confirmed

## Lineage
upstream_tables 0, downstream_tables 1, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 7, users_30d 1.
Common join columns: currency_code; common filter columns: currency_code, effective_date, rate_type (from 7 sampled statements, 6 distinct shapes).

## Data quality flags
* Latest `effective_date` is 2026-11-30, earlier than the 2026-12-10 valuation date in the published tables: an exact-date join to the valuation date finds no rate; use the as-of rule.

## Materialization signals
* multi_join (Loss Ratio needs premium or policy summary + financial detail + fx_rates, docs/research/02_kpi_definitions.md)
* fan_out (many_to_many currency_code = currency_code from loss_claims_financial_detail)
* fan_out (many_to_many CurrencyCode = currency_code from eclipse_loss)
* hot_table (queries_30d 7, top ceil(15/4) by usage)
* filter_columns (categorical): currency_code, rate_type
