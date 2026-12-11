# Profile: crb_we_di_uat.published.test_results

* Rows: 2007 | Size: 34137 | Files: 3 | Figures: exact
* Grain: one row per test run x category x scenario x assertion | Primary key: run_id, category, scenario, check_name (verified by pattern C: 0 duplicate rows) | Role: other (pipeline audit)
* Update cadence: static / ad hoc batch load (3 data commits: CREATE TABLE, WRITE), last write 2026-12-10 21:22:47 (DESCRIBE HISTORY)

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| run_id | string | 0.000 | 1 | 0.000 | key | Lakeflow job run ID. |
| category | string | 0.000 | 4 | 0.002 | key | fixture/negative_control/contract/pdf/genie. |
| scenario | string | 0.000 | 6 | 0.003 | key | Scenario identifier. |
| check_name | string | 0.000 | 1327 | 0.661 | key | sensitive (values withheld). Assertion name. |
| expected | string | 0.000 | 396 | 0.197 | dimension | Expected value or behavior. |
| actual | string | 0.000 | 397 | 0.198 | dimension | Observed result. |
| passed | boolean | 0.000 | 1 | 0.000 | dimension | Assertion result; Genie scores do not fail the job. |
| tested_at | timestamp | 0.000 | 2007 | 1.000 | date | Execution time. |

## Value distributions
* `tested_at`: min 2026-12-10 21:20:23, max 2026-12-10 21:22:46
* `category` values: fixture (1681), published (228), pdf (93), negative_control (5)
* `scenario` values: S1 (692), S1_cutoff (653), S2 (292), all (228), S4 (88), S3 (54)
* Constant columns (1 distinct value): `run_id`, `passed`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| (none) | no join candidates to other source tables | | |

## Coded values
* `category`: fixture (1681), published (228), pdf (93), negative_control (5) - meaning: not confirmed
* `scenario`: S1 (692), S1_cutoff (653), S2 (292), all (228), S4 (88), S3 (54) - meaning: not confirmed
* `run_id`: one value (2007 rows); a job run id, not reproduced here

## Lineage
upstream_tables 0, downstream_tables 0, entity_types 1, last_seen 2026-12-10 21:22:48 (last 90 days; counts only)

## Usage
queries_30d 2, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 1 distinct query shapes)

## Data quality flags
* `category` comment lists fixture/negative_control/contract/pdf/genie, but the data holds fixture, published, pdf, negative_control (comment and data disagree).

## Materialization signals
none (pipeline audit table; not a metric view source)
