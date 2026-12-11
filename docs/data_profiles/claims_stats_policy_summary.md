# Profile: crb_we_di_uat.published.claims_stats_policy_summary

* Rows: 219 | Size: n/a (materialized view; DESCRIBE DETAIL has no size) | Files: n/a | Figures: exact
* Grain: one row per policy at the valuation date | Primary key: policy_number (verified by pattern C: 0 duplicate rows) | Role: fact
* Update cadence: unknown (DESCRIBE HISTORY not supported: EXPECT_TABLE_NOT_VIEW, materialized view); refreshed by its pipeline

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| policy_number | string | 0.000 | 219 | 1.000 | key | Policy reference. |
| policy_inception | date | 0.000 | 6 | 0.027 | date | Inception. |
| policy_expiration | date | 0.000 | 6 | 0.027 | date | Inclusive expiry. |
| client_name | string | 0.000 | 4 | 0.018 | dimension | Client/broker office from PAS, per policy. |
| insured_name | string | 0.000 | 44 | 0.201 | text | sensitive (values withheld). Insured entity from PAS, not inferred from Eclipse ClientName. |
| hereto_share_pct | decimal(9,4) | 0.000 | 1 | 0.005 | measure | HERETO share from this PAS policy. |
| risk_covered | string | 0.000 | 1 | 0.005 | dimension | PAS risk description. |
| claims_count | bigint | 0.000 | 5 | 0.023 | measure | Distinct long-form claims; a split-currency claim counts once. Nil policies from PAS count 0 |
| paid_usd | decimal(18,2) | 0.000 | 209 | 0.954 | measure | Indemnity plus deduplicated fees converted at selected FX on/before as_at. |
| outstanding_usd | decimal(18,2) | 0.000 | 3 | 0.014 | measure | Rebuilt balance converted to USD. |
| incurred_usd | decimal(18,2) | 0.000 | 209 | 0.954 | measure | Paid plus outstanding in USD for this test environment. |
| gross_premium_usd | decimal(18,2) | 0.000 | 3 | 0.014 | measure | PAS synthetic premium converted to USD. |
| loss_ratio | decimal(18,8) | 0.000 | 209 | 0.954 | measure | Incurred/premium fraction; null if premium is zero, never infinity. |
| valuation_date | date | 0.000 | 1 | 0.005 | date | Valuation used by this result. |
| fx_rate_type | string | 0.000 | 1 | 0.005 | dimension | FX rate type (ECLIPSE default). |

## Value distributions
* `policy_inception`: min 2021-01-01, max 2026-01-01
* `policy_expiration`: min 2021-12-31, max 2026-12-31
* `claims_count`: min 0, max 4, avg 1.02
* `paid_usd`: min 0.00, max 20431374.50, avg 114879.32
* `outstanding_usd`: min 0.00, max 50000.00, avg 344.29
* `incurred_usd`: min 0.00, max 20431374.50, avg 115223.61
* `gross_premium_usd`: min 500000.00, max 25000000.00, avg 621004.57
* `loss_ratio`: min 0, max 0.81725498, avg 0.04 (per-policy ratio; do not average it, recompute as sum(incurred_usd) / sum(gross_premium_usd))
* `valuation_date`: min = max 2026-12-10
* `policy_inception` values: 2024-01-01 (44), 2023-01-01 (44), 2025-01-01 (44), 2022-01-01 (43), 2021-01-01 (42), 2026-01-01 (2)
* `client_name` values: WTW Brokers London (204), WTW Brokers Singapore (5), WTW Brokers Hong Kong (5), Various (5)
* `claims_count` values: 1 (201), 0 (10), 3 (4), 2 (3), 4 (1)
* `outstanding_usd` values: 0.00 (217), 50000.00 (1), 25400.00 (1)
* `gross_premium_usd` values: 500000.00 (214), 1000000.00 (4), 25000000.00 (1)
* Constant columns (1 distinct value): `hereto_share_pct` (100.0000), `risk_covered`, `valuation_date`, `fx_rate_type`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| policy_number | crb_we_di_uat.raw.pas_policy.policy_number | 0.0000 | one_to_one |
| policy_number (referenced) | from crb_we_di_uat.published.claims_stats_claim_lines.policy_number | unreferenced 0.0457 | many_to_one (as right side) |

## Coded values
* `fx_rate_type`: ECLIPSE (219) - ECLIPSE default per comment

## Lineage
upstream_tables 3, downstream_tables 0, entity_types 2, last_seen 2026-12-10 21:36:34 (last 90 days; counts only)

## Usage
queries_30d 3, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 3 distinct query shapes)

## Data quality flags
* 10 of 219 policies (0.0457) have no claim lines (claims_count = 0; nil-claim policies).
* The 2026-01-01 inception year has 2 policies only (partial year).
* Premium is written (gross) premium, not earned (docs/research/02_kpi_definitions.md).

## Materialization signals
* multi_join (Loss Ratio needs policy summary or premium + financial detail + fx_rates, docs/research/02_kpi_definitions.md); this table already pre-joins them per policy in USD
* fan_out (one side of claims_stats_claim_lines policy_number = policy_number; up to 8 rows per key)
