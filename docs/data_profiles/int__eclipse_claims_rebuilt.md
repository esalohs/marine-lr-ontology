# Profile: crb_we_di_uat.transform.int__eclipse_claims_rebuilt

* Rows: 670 | Size: n/a (materialized view; DESCRIBE DETAIL has no size) | Files: n/a | Figures: exact
* Grain: one row per claim x interest x currency | Primary key: BrokerClaimNumber, interest, CurrencyCode (verified by pattern C: 0 duplicate rows) | Role: fact
* Update cadence: unknown (DESCRIBE HISTORY not supported: EXPECT_TABLE_NOT_VIEW, materialized view); refreshed by its pipeline

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| PolicyNumber | string | 0.000 | 209 | 0.312 | fk | e.g. `91001M21` = 5-digit programme + `M` + 2-digit year |
| PolicyInception | date | 0.000 | 5 | 0.007 | date | Policy Inception. |
| PolicyExpiration | date | 0.000 | 5 | 0.007 | date | inception + 1 year - 1 day |
| BrokerClaimNumber | string | 0.000 | 223 | 0.333 | key | long form `B0801` + PolicyNumber + 3 letters |
| ClaimStatus | string | 0.000 | 2 | 0.003 | dimension | `Open`, `Closed` |
| IncidentDate | date | 0.000 | 5 | 0.007 | date | within policy period |
| ClientName | string | 0.000 | 45 | 0.067 | dimension | often the WTW broker office, NOT the insured (important quirk) |
| LocationName | string | 0.000 | 2 | 0.003 | dimension | e.g. "Canada to Finland", "Houston" |
| ClaimDescription | string | 0.000 | 2 | 0.003 | dimension | short free text ("Wet damage", "Container rejection claim") |
| CurrencyCode | string | 0.000 | 3 | 0.004 | key | ISO 4217: USD, GBP, EUR (others allowed) |
| interest | string | 0.000 | 3 | 0.004 | key | Canonical interest section. |
| paid_indemnity | decimal(19,4) | 0.000 | 220 | 0.328 | measure | Appendix A: signed net excluding expenses, abs per participation then summed. |
| paid_fees | decimal(19,4) | 0.000 | 46 | 0.069 | measure | Appendix A/C fee deduplication and abs of net per participation. |
| outstanding | decimal(19,4) | 0.000 | 4 | 0.006 | measure | Latest movement balance per participation/currency, all sections on that movement. |

## Value distributions
* `PolicyInception`: min 2021-01-01, max 2025-01-01
* `IncidentDate`: min 2021-02-15, max 2025-02-15
* `paid_indemnity`: min 0.0000, max 20000000.0000, avg 36536.88
* `paid_fees`: min 0.0000, max 10000.0000, avg 178.04
* `outstanding`: min 0.0000, max 49000.0000, avg 104.48
* `PolicyInception` values: 2025-01-01 (138), 2024-01-01 (137), 2023-01-01 (134), 2021-01-01 (132), 2022-01-01 (129)
* `ClaimStatus` values: Closed (664), Open (6)
* `ClientName` top values: WTW Brokers London (326), Prairie Grain Co (24), then fictional cargo traders and Various (9 each)
* `LocationName` values: Canada to Finland (335), Fictional Harbour Terminal (335)
* `ClaimDescription` values: Container wet damage (synthetic) (668), General average contribution (2)
* `CurrencyCode` values: USD (250), GBP (231), EUR (189)
* `interest` values: expenses (224), cargo (223), general average (223)
* `outstanding` values: 0.0000 (666), 1000.0000 (2), 49000.0000 (1), 19000.0000 (1)

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| BrokerClaimNumber | crb_we_di_uat.published.loss_claims.broker_claim_number | 0.0000 | many_to_one |
| PolicyNumber | crb_we_di_uat.raw.pas_policy.policy_number | 0.0000 | many_to_one |

## Coded values
* `ClaimStatus`: Closed (664), Open (6) - per comment
* `CurrencyCode`: USD (250), GBP (231), EUR (189) - ISO 4217
* `interest`: expenses (224), cargo (223), general average (223) - meaning: not confirmed. A `general average` row exists for every claim here, while `ClaimDescription = 'General average contribution'` appears on 2 rows and `claims_stats_claim_lines` has 1 `general average` line; the GA population rule is not settled by EDA.
* `ClaimDescription`: Container wet damage (synthetic) (668), General average contribution (2)

## Lineage
upstream_tables 1, downstream_tables 0, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 2, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 2 distinct query shapes)

## Data quality flags
* Amounts are native currency (3 currencies); convert before summing across currencies.
* `ClientName` is often a broker office, not the insured (per comment).

## Materialization signals
none
