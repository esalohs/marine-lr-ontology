# Profile: crb_we_di_uat.published.claim_policy

* Rows: 219 | Size: n/a (materialized view; DESCRIBE DETAIL has no size) | Files: n/a | Figures: exact
* Grain: one row per policy (claim-policy surrogate) | Primary key: claim_policy_id (verified by pattern C: 0 duplicate rows) | Role: dimension
* Update cadence: unknown (DESCRIBE HISTORY not supported: EXPECT_TABLE_NOT_VIEW, materialized view); refreshed by its pipeline

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| claim_policy_id | bigint | 0.000 | 219 | 1.000 | key | Stable positive synthetic surrogate key. |
| claim_policy_key | string | 0.000 | 219 | 1.000 | fk | sensitive (values withheld). UUIDv5 of policy number/ISO inception/ISO expiry |
| pas_policy_id | bigint | 0.000 | 219 | 1.000 | fk | PAS policy identifier. |
| policy_number | string | 0.000 | 219 | 1.000 | fk | Policy number, including nil-claim policies. |
| placement_id | string | 0.000 | 44 | 0.201 | fk | Synthetic programme prefix. |
| policy_effective_date | date | 0.000 | 6 | 0.027 | date | Policy inception. |
| policy_expiration_date | date | 0.000 | 6 | 0.027 | date | Inclusive expiry. |
| etl_updated_date | timestamp | 0.000 | 1 | 0.005 | date | Pipeline publication timestamp, not source valuation. |

## Value distributions
* `pas_policy_id`: min 12021, max 500199
* `policy_effective_date`: min 2021-01-01, max 2026-01-01
* `policy_expiration_date`: min 2021-12-31, max 2026-12-31
* `etl_updated_date`: min = max 2026-12-10 21:16:35
* `placement_id` top values: 94004 (5), 95010 (5), 95013 (5), 95015 (5), 95007 (5), 95009 (5), 95006 (5), 95012 (5), 95014 (5), 95004 (5)
* `policy_effective_date` top values: 2025-01-01 (44), 2023-01-01 (44), 2024-01-01 (44), 2022-01-01 (43), 2021-01-01 (42), 2026-01-01 (2)
* `policy_expiration_date` top values: 2025-12-31 (44), 2023-12-31 (44), 2024-12-31 (44), 2022-12-31 (43), 2021-12-31 (42), 2026-12-31 (2)
* Constant columns (1 distinct value): `etl_updated_date`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| claim_policy_id (referenced) | from crb_we_di_uat.published.loss_claims.claim_policy_id | unreferenced 0.0457 | many_to_one (as right side) |
| pas_policy_id | crb_we_di_uat.raw.pas_policy.policy_id | 0.0000 | one_to_one |
| policy_number | crb_we_di_uat.raw.pas_policy.policy_number | 0.0000 | one_to_one |

## Coded values
none

## Lineage
upstream_tables 1, downstream_tables 1, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 3, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 3 distinct query shapes)

## Data quality flags
* 10 of 219 keys (0.0457) not referenced by loss_claims on claim_policy_id = claim_policy_id (nil-claim policies, per the policy_number comment)

## Materialization signals
* fan_out (one side of loss_claims claim_policy_id = claim_policy_id; up to 4 rows per key)
