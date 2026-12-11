# Profile: crb_we_di_uat.raw.client_party

* Rows: 48 | Size: 1978 | Files: 1 | Figures: exact
* Grain: one row per party (name variant) | Primary key: party_id (verified by pattern C: 0 duplicate rows) | Role: dimension
* Update cadence: static / ad hoc batch load (2 data commits: CREATE OR REPLACE TABLE, WRITE), last write 2026-12-10 21:15:41 (DESCRIBE HISTORY)

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| party_id | bigint | 0.000 | 48 | 1.000 | key | Synthetic party identifier. |
| global_party_id | bigint | 0.000 | 47 | 0.979 | fk | Global identifier linking approved name variants. |
| party_name | string | 0.000 | 48 | 1.000 | text | sensitive (values withheld). Fictional insured name or permitted broker office label. |
| is_broker_office | boolean | 0.000 | 2 | 0.042 | dimension | True for broker offices, which must not be used as the insured party. |

## Value distributions
* `party_id`: min 1, max 9003
* `global_party_id`: min 1001, max 9003
* `is_broker_office` values: False (45), True (3)

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| party_id (referenced) | from crb_we_di_uat.published.loss_claims.client_party_id | unreferenced 0.1042 | many_to_one (as right side) |
| global_party_id (referenced) | from crb_we_di_uat.raw.eclipse_loss.GlobalClientId | unreferenced 0.0851 | many_to_many (as right side) |

## Coded values
* `is_broker_office`: False (45), True (3) - meaning per column comment: True = broker office, must not be used as the insured party

## Lineage
upstream_tables 0, downstream_tables 1, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 2, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 2 distinct query shapes)

## Data quality flags
* `global_party_id` is not unique (47 distinct over 48 rows): one global id carries two name variants, so a join on `global_party_id` is many_to_many.
* 5 of 48 keys (0.1042) not referenced by loss_claims on client_party_id = party_id
* 4 of 47 keys (0.0851) not referenced by eclipse_loss on GlobalClientId = global_party_id

## Materialization signals
* fan_out (one side of loss_claims client_party_id = party_id; up to 16 rows per key)
* fan_out (many_to_many GlobalClientId = global_party_id)
