# Profile: crb_we_di_uat.published.report_parse_results

* Rows: 4 | Size: 48235 | Files: 4 | Figures: exact
* Grain: one row per report scenario | Primary key: scenario (verified by pattern C: 0 duplicate rows) | Role: other (pipeline audit)
* Update cadence: static / ad hoc batch load (5 data commits: CREATE TABLE, WRITE), last write 2026-12-10 21:22:46 (DESCRIBE HISTORY)

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| scenario | string | 0.000 | 4 | 1.000 | key | Scenario ID. |
| input_hash | string | 0.000 | 4 | 1.000 | text | sensitive (values withheld). Hash of report business content for inference caching. |
| pdf_path | string | 0.000 | 4 | 1.000 | text | sensitive (values withheld). Governed reports volume path. |
| parsed_json | string | 0.000 | 4 | 1.000 | text | sensitive (values withheld). Persisted ai_parse_document response JSON. |
| parsed_at | timestamp | 0.000 | 4 | 1.000 | date | When AI parsing ran. |

## Value distributions
* `parsed_at`: min 2026-12-10 21:22:10, max 2026-12-10 21:22:45
* `scenario` values: S1 (1), S2 (1), S3 (1), S4 (1)

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| (none) | no join candidates to other source tables | | |

## Coded values
* `scenario`: S1 (1), S2 (1), S3 (1), S4 (1) - meaning: not confirmed

## Lineage
upstream_tables 0, downstream_tables 0, entity_types 1, last_seen 2026-12-10 21:22:46 (last 90 days; counts only)

## Usage
queries_30d 8, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 2 distinct query shapes)

## Data quality flags
none

## Materialization signals
* hot_table (queries_30d 8, top ceil(15/4) by usage); not a metric view source (pipeline audit table)
