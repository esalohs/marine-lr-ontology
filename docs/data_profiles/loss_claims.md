# Profile: crb_we_di_uat.published.loss_claims

* Rows: 223 | Size: n/a (materialized view; DESCRIBE DETAIL has no size) | Files: n/a | Figures: exact
* Grain: one row per claim (long-form broker claim reference) | Primary key: claim_id (verified by pattern C: 0 duplicate rows); broker_claim_number is also unique (223 distinct) | Role: dimension
* Update cadence: unknown (DESCRIBE HISTORY not supported: EXPECT_TABLE_NOT_VIEW, materialized view); refreshed by its pipeline

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| claim_id | bigint | 0.000 | 223 | 1.000 | key | Stable claim surrogate; shared across participations/currencies. |
| claim_key | string | 0.000 | 223 | 1.000 | fk | sensitive (values withheld). Policy plus long-form broker claim reference. |
| lob_id | bigint | 0.000 | 1 | 0.004 | fk | Synthetic marine cargo line of business. |
| loss_id | bigint | 0.000 | 223 | 1.000 | fk | Stable synthetic loss surrogate. |
| claim_policy_id | bigint | 0.000 | 209 | 0.937 | fk | Policy surrogate. |
| risk_location_id | bigint | 0.000 | 2 | 0.009 | fk | Synthetic location surrogate. |
| client_party_id | bigint | 0.000 | 43 | 0.193 | fk | INSURED party resolved via PAS/client_party; never a broker office. |
| data_source_instance_id | int | 0.000 | 1 | 0.004 | fk | Eclipse source 50000. |
| claim_scope_code | string | 0.000 | 1 | 0.004 | dimension | Marine cargo test scope. |
| carrier_claim_number | string | 0.000 | 223 | 1.000 | fk | sensitive (values withheld). Fictional carrier reference. |
| broker_claim_number | string | 0.000 | 223 | 1.000 | key | Long broker claim reference, short-form duplicates excluded. |
| claim_status_code | string | 0.000 | 2 | 0.009 | dimension | Latest Open/Closed status. |
| cause_of_loss_code | string | 0.000 | 1 | 0.004 | dimension | Synthetic cause code. |
| claimant_name | string | 1.000 | 0 | 0.000 | text | sensitive (values withheld). Null in this synthetic environment; no real person data. |
| coverage_type | string | 0.000 | 1 | 0.004 | dimension | Marine cargo. |
| description | string | 0.000 | 2 | 0.009 | text | sensitive (values withheld). Fictional source loss description. |
| litigation_description | string | 1.000 | 0 | 0.000 | text | sensitive (values withheld). Null: litigation not modelled. |
| error_details | string | 1.000 | 0 | 0.000 | dimension | Null for clean fixtures. |
| consistency_grade | string | 0.000 | 1 | 0.004 | dimension | High for clean fixture rows. |
| is_inconsistent | boolean | 0.000 | 1 | 0.004 | dimension | False for validated fixture rows. |
| is_litigation | boolean | 0.000 | 1 | 0.004 | dimension | False in this synthetic environment. |
| accident_date | date | 0.000 | 5 | 0.022 | date | Incident date. |
| close_date | date | 0.009 | 6 | 0.027 | date | Latest movement date for closed claims; null if open. |
| etl_updated_date | timestamp | 0.000 | 1 | 0.004 | date | Pipeline publication time. |

## Value distributions
* `client_party_id`: min 1, max 2039
* `accident_date`: min 2021-02-15, max 2025-02-15
* `close_date`: min 2021-05-15, max 2026-01-15
* `etl_updated_date`: min = max 2026-12-10 21:16:42
* `risk_location_id`: 2 values (112 and 111 rows)
* `claim_status_code` values: Closed (221), Open (2)
* `accident_date` values: 2025-02-15 (46), 2024-02-15 (46), 2023-02-15 (45), 2021-02-15 (43), 2022-02-15 (43)
* `close_date` values: 2023-05-15 (45), 2025-05-15 (45), 2024-05-15 (44), 2021-05-15 (43), 2022-05-15 (43), null (2), 2026-01-15 (1)
* Constant columns (1 distinct value): `lob_id`, `data_source_instance_id`, `claim_scope_code`, `cause_of_loss_code`, `coverage_type`, `consistency_grade`, `is_inconsistent`, `is_litigation`, `etl_updated_date`
* Always null: `claimant_name`, `litigation_description`, `error_details`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| claim_policy_id | crb_we_di_uat.published.claim_policy.claim_policy_id | 0.0000 | many_to_one |
| client_party_id | crb_we_di_uat.raw.client_party.party_id | 0.0000 | many_to_one |
| claim_id (referenced) | from crb_we_di_uat.published.loss_claims_financial_detail.claim_id | unreferenced 0.0000 | many_to_one (as right side) |
| broker_claim_number (referenced) | from crb_we_di_uat.published.claims_stats_claim_lines.broker_claim_number | unreferenced 0.0000 | many_to_one (as right side) |
| broker_claim_number (referenced) | from crb_we_di_uat.raw.eclipse_loss.BrokerClaimNumber | unreferenced 0.0000 | many_to_one (as right side) |
| broker_claim_number (referenced) | from crb_we_di_uat.transform.int__eclipse_claims_rebuilt.BrokerClaimNumber | unreferenced 0.0000 | many_to_one (as right side) |
| broker_claim_number (referenced) | from crb_we_di_uat.transform.int__eclipse_participations_rebuilt.broker_claim_number | unreferenced 0.0000 | many_to_one (as right side) |

## Coded values
* `claim_scope_code`: MARINE_CARGO (223) - meaning: not confirmed
* `claim_status_code`: Closed (221), Open (2) - latest Open/Closed status per comment
* `cause_of_loss_code`: CARGO_DAMAGE (223) - constant; it cannot identify general average claims (open question in docs/research/02_kpi_definitions.md). See `interest = 'general average'` in claims_stats_claim_lines / int__eclipse_claims_rebuilt instead.
* `coverage_type`: Marine Cargo (223)
* `consistency_grade`: High (223)

## Lineage
upstream_tables 4, downstream_tables 1, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 2, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 2 distinct query shapes)

## Data quality flags
* `claimant_name`, `litigation_description`, `error_details` are always null
* 9 columns are constant (see above); they add no dimension value

## Materialization signals
* fan_out (one side of loss_claims_financial_detail claim_id = claim_id; up to 4 rows per key)
* fan_out (one side of claims_stats_claim_lines broker_claim_number = broker_claim_number; up to 4 rows per key)
* fan_out (one side of eclipse_loss BrokerClaimNumber = broker_claim_number; up to 40 rows per key)
* fan_out (one side of int__eclipse_claims_rebuilt BrokerClaimNumber = broker_claim_number; up to 6 rows per key)
* fan_out (one side of int__eclipse_participations_rebuilt broker_claim_number = broker_claim_number; up to 4 rows per key)
