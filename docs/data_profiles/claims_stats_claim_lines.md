# Profile: crb_we_di_uat.published.claims_stats_claim_lines

* Rows: 449 | Size: n/a (materialized view; DESCRIBE DETAIL has no size) | Files: n/a | Figures: exact
* Grain: one row per claim x kind x interest x currency | Primary key: broker_claim_number, kind, interest, currency_code (verified by pattern C: 0 duplicate rows) | Role: fact
* Update cadence: unknown (DESCRIBE HISTORY not supported: EXPECT_TABLE_NOT_VIEW, materialized view); refreshed by its pipeline

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| policy_number | string | 0.000 | 209 | 0.465 | fk | Policy reference. |
| policy_inception | date | 0.000 | 5 | 0.011 | date | Inception. |
| policy_expiration | date | 0.000 | 5 | 0.011 | date | Inclusive expiry. |
| client_name | string | 0.000 | 4 | 0.009 | dimension | Client/broker office from PAS, per policy. |
| insured_name | string | 0.000 | 43 | 0.096 | text | sensitive (values withheld). Insured entity from PAS, not inferred from Eclipse ClientName. |
| hereto_share_pct | decimal(9,4) | 0.000 | 1 | 0.002 | measure | HERETO share from this PAS policy. |
| risk_covered | string | 0.000 | 1 | 0.002 | dimension | PAS risk description. |
| broker_claim_number | string | 0.000 | 223 | 0.497 | key | Long-form broker claim reference. |
| claim_status | string | 0.000 | 2 | 0.004 | dimension | Latest claim status at the valuation. |
| loss_date | date | 0.000 | 5 | 0.011 | date | Incident date. |
| location | string | 0.000 | 2 | 0.004 | dimension | Source location at latest claim record. |
| description | string | 0.000 | 2 | 0.004 | text | sensitive (values withheld). Fictional loss description. |
| source_client_name | string | 0.000 | 45 | 0.100 | dimension | Original Eclipse ClientName for the claim block; may be a broker office, not the PAS insured |
| interest | string | 0.000 | 3 | 0.007 | key | Lower-case interest from the final LossKey segment. |
| kind | string | 0.000 | 2 | 0.004 | key | Claim or Fee; Appendix C placement. |
| currency_code | string | 0.000 | 3 | 0.007 | key | Native currency; do not aggregate across currencies without FX. |
| settled | decimal(19,4) | 0.000 | 265 | 0.590 | measure | Rebuilt native settled amount for this kind/interest. |
| outstanding | decimal(19,4) | 0.000 | 4 | 0.009 | measure | Native balance; reference layout places combined section OS on Claim lines. |

## Value distributions
* `policy_inception`: min 2021-01-01, max 2025-01-01
* `loss_date`: min 2021-02-15, max 2025-02-15
* `settled`: min 0.0000, max 20000000.0000, avg 54786.18
* `outstanding`: min 0.0000, max 49000.0000, avg 155.90
* `policy_inception` values: 2024-01-01 (93), 2025-01-01 (92), 2023-01-01 (90), 2021-01-01 (88), 2022-01-01 (86)
* `client_name` values: WTW Brokers London (400), Various (35), WTW Brokers Singapore (13), WTW Brokers Hong Kong (1)
* `claim_status` values: Closed (443), Open (6)
* `loss_date` values: 2024-02-15 (93), 2025-02-15 (92), 2023-02-15 (90), 2021-02-15 (88), 2022-02-15 (86)
* `location` values: Canada to Finland (225), Fictional Harbour Terminal (224)
* `source_client_name` top 10: WTW Brokers London (219), Prairie Grain Co (16), Various (7), then several fictional cargo traders and WTW Brokers Singapore (6 each)
* `interest` values: expenses (225), cargo (223), general average (1)
* `kind` values: Claim (226), Fee (223)
* `currency_code` values: USD (168), GBP (155), EUR (126)
* `outstanding` values: 0.0000 (445), 1000.0000 (2), 49000.0000 (1), 19000.0000 (1)
* Constant columns (1 distinct value): `hereto_share_pct`, `risk_covered`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| policy_number | crb_we_di_uat.published.claims_stats_policy_summary.policy_number | 0.0000 | many_to_one |
| broker_claim_number | crb_we_di_uat.published.loss_claims.broker_claim_number | 0.0000 | many_to_one |

## Coded values
* `claim_status`: Closed (443), Open (6) - latest status per comment
* `interest`: expenses (225), cargo (223), general average (1) - `general average` is the only coded value seen that names the general average population; treat as the GA flag candidate (meaning not confirmed by a source)
* `kind`: Claim (226), Fee (223) - per comment
* `currency_code`: USD (168), GBP (155), EUR (126) - ISO 4217

## Lineage
upstream_tables 2, downstream_tables 0, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 2, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 2 distinct query shapes)

## Data quality flags
* `settled` and `outstanding` are native currency (3 currencies); sum only within a currency or after FX conversion.
* `client_name` (PAS) and `source_client_name` (Eclipse) differ; the latter is often a broker office.

## Materialization signals
none
