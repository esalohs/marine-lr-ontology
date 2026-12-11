# Profile: crb_we_di_uat.transform.int__eclipse_participations_rebuilt

* Rows: 447 | Size: n/a (materialized view; DESCRIBE DETAIL has no size) | Files: n/a | Figures: exact
* Grain: one row per claim participation | Primary key: part_id (verified by pattern C: 0 duplicate rows) | Role: fact
* Update cadence: unknown (DESCRIBE HISTORY not supported: EXPECT_TABLE_NOT_VIEW, materialized view); refreshed by its pipeline

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| policy_number | string | 0.000 | 209 | 0.468 | fk | Policy. |
| broker_claim_number | string | 0.000 | 223 | 0.499 | fk | Claim. |
| currency_code | string | 0.000 | 3 | 0.007 | dimension | Native currency. |
| part_id | string | 0.000 | 447 | 1.000 | key | LossKey segment 5. |
| movement_date | date | 0.000 | 6 | 0.013 | date | Latest selected participation movement date. |
| movement_id | string | 0.000 | 2 | 0.004 | dimension | Latest selected movement ID. |
| paid_indemnity | decimal(19,4) | 0.000 | 436 | 0.975 | measure | Abs of the signed non-expenses net for this participation. |
| paid_fees | decimal(19,4) | 0.000 | 78 | 0.174 | measure | Abs of deduplicated signed fee net for this participation. |
| outstanding_claim | decimal(19,4) | 0.000 | 5 | 0.011 | measure | Indemnity balance on latest participation movement. |
| outstanding_fees | decimal(19,4) | 0.000 | 3 | 0.007 | measure | Fee balance on latest participation movement. |

## Value distributions
* `movement_date`: min 2021-05-15, max 2026-01-15
* `paid_indemnity`: min 0.0000, max 12000000.0000, avg 54764.45
* `paid_fees`: min 0.0000, max 6000.0000, avg 266.86
* `outstanding_claim`: min 0.0000, max 29400.0000, avg 152.13
* `outstanding_fees`: min 0.0000, max 600.0000, avg 4.47
* `currency_code` values: USD (167), GBP (154), EUR (126)
* `movement_date` values: 2024-05-15 (91), 2023-05-15 (90), 2025-05-15 (90), 2021-05-15 (88), 2022-05-15 (86), 2026-01-15 (2)
* `outstanding_claim` values: 0.0000 (443), 29400.0000 (1), 11400.0000 (1), 19600.0000 (1), 7600.0000 (1)
* `outstanding_fees` values: 0.0000 (443), 600.0000 (2), 400.0000 (2)

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| broker_claim_number | crb_we_di_uat.published.loss_claims.broker_claim_number | 0.0000 | many_to_one |

## Coded values
* `currency_code`: USD (167), GBP (154), EUR (126) - ISO 4217
* `movement_id`: 0003 (445), 0004 (2) - meaning: not confirmed

## Lineage
upstream_tables 1, downstream_tables 1, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 2, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 2 distinct query shapes)

## Data quality flags
* Amounts are native currency (3 currencies); do not sum across `currency_code` without FX conversion.

## Materialization signals
none
