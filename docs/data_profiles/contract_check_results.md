# Profile: crb_we_di_uat.published.contract_check_results

* Rows: 54 | Size: 2646 | Files: 1 | Figures: exact
* Grain: one row per check run x table x check | Primary key: run_id, table_name, check_name (verified by pattern C: 0 duplicate rows) | Role: other (pipeline audit)
* Update cadence: static / ad hoc batch load (2 data commits: CREATE TABLE, WRITE), last write 2026-12-10 21:19:57 (DESCRIBE HISTORY)

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| run_id | string | 0.000 | 1 | 0.019 | key | Job run ID. |
| table_name | string | 0.000 | 15 | 0.278 | key | sensitive (values withheld). Contracted table. |
| check_name | string | 0.000 | 9 | 0.167 | key | Schema or quality check. |
| violations | bigint | 0.000 | 1 | 0.019 | dimension | Violation count. |
| passed | boolean | 0.000 | 1 | 0.019 | dimension | True only if the check passed. |
| checked_at | timestamp | 0.000 | 1 | 0.019 | date | Check time. |

## Value distributions
* `violations`: min 0, max 0
* `checked_at`: min = max 2026-12-10 21:19:53
* `check_name` top values: schema (15), required_values (15), unique_key (13), participation (2), movement_window (2), currency (2), nonnegative_paid (2), key_segments (2), movement_grain (1)
* Constant columns (1 distinct value): `run_id`, `violations`, `passed`, `checked_at`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| (none) | no join candidates to other source tables | | |

## Coded values
* `check_name`: schema (15), required_values (15), unique_key (13), participation (2), movement_window (2), currency (2), nonnegative_paid (2), key_segments (2), movement_grain (1) - meaning: not confirmed
* `run_id`: one value (54 rows); a job run id, not reproduced here

## Lineage
upstream_tables 0, downstream_tables 0, entity_types 1, last_seen 2026-12-10 21:19:58 (last 90 days; counts only)

## Usage
queries_30d 1, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 1 distinct query shapes)

## Data quality flags
none

## Materialization signals
none (pipeline audit table; not a metric view source)
