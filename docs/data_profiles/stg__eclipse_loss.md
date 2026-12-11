# Profile: crb_we_di_uat.transform.stg__eclipse_loss

* Rows: 4471 | Size: n/a (materialized view; DESCRIBE DETAIL has no size) | Files: n/a | Figures: exact
* Grain: one row per Eclipse loss movement (staged) | Primary key: LossId (verified by pattern C: 0 duplicate rows) | Role: fact
* Update cadence: unknown (DESCRIBE HISTORY not supported: EXPECT_TABLE_NOT_VIEW, materialized view); refreshed by its pipeline

Same 47 columns as raw.eclipse_loss plus `source_catalog`, `source_schema`, `part_id`, `mv_id`, `interest` (parsed from LossKey).

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| source_catalog | string | 0.000 | 1 | 0.000 | dimension | The supplied catalog from which these rows originated. |
| source_schema | string | 0.000 | 1 | 0.000 | dimension | Source schema raw. |
| LossId | string | 0.000 | 4471 | 1.000 | key | sensitive (values withheld). unique per row |
| LossKey | string | 0.000 | 4471 | 1.000 | fk | sensitive (values withheld). pipe-delimited, see 2.2 |
| DataSourceInstanceId | int | 0.000 | 1 | 0.000 | fk | always 50000 (Eclipse) for this use case; partition column |
| GlobalClientId | int | 0.000 | 43 | 0.010 | fk | stable per insured |
| PolicyNumber | string | 0.000 | 209 | 0.047 | fk | e.g. `91001M21` = 5-digit programme + `M` + 2-digit year |
| PolicyInception | date | 0.000 | 5 | 0.001 | date | Policy Inception. |
| PolicyExpiration | date | 0.000 | 5 | 0.001 | date | inception + 1 year - 1 day |
| CarrierClaimNumber | string | 0.000 | 447 | 0.100 | fk | insurer reference, may be null |
| BrokerClaimNumber | string | 0.000 | 223 | 0.050 | fk | long form `B0801` + PolicyNumber + 3 letters |
| ClaimDescription | string | 0.000 | 2 | 0.000 | dimension | short free text |
| ClaimStatus | string | 0.000 | 2 | 0.000 | dimension | `Open`, `Closed` |
| ClassOfBusiness | string | 0.000 | 1 | 0.000 | dimension | marine cargo |
| ClaimType | string | 0.000 | 1 | 0.000 | dimension | Claim Type. |
| CleansedClientName | string | 0.000 | 45 | 0.010 | dimension | same as ClientName |
| ClientName | string | 0.000 | 45 | 0.010 | dimension | often the WTW broker office, NOT the insured (important quirk) |
| IncidentDate | date | 0.000 | 5 | 0.001 | date | within policy period |
| IncidentEndDate | date | 1.000 | 0 | 0.000 | date | nullable |
| DateClaimOpened | date | 0.000 | 5 | 0.001 | date | Date Claim Opened. |
| ClaimsReported | timestamp | 0.000 | 5 | 0.001 | date | Claims Reported. |
| LocationName | string | 0.000 | 2 | 0.000 | dimension | e.g. "Canada to Finland", "Houston" |
| DetailedLossLocation | string | 0.000 | 2 | 0.000 | dimension | usually = LocationName |
| CATStartdate | date | 1.000 | 0 | 0.000 | date | nullable |
| CATEnddate | date | 1.000 | 0 | 0.000 | date | nullable |
| lloydscatastrophecode | string | 1.000 | 0 | 0.000 | dimension | nullable |
| ParticipationName | string | 0.000 | 2 | 0.000 | dimension | fictional insurer / syndicate name |
| ParticipationDescription | string | 0.000 | 1 | 0.000 | dimension | Participation Description. |
| ParticipationType | string | 0.000 | 3 | 0.001 | dimension | `UW`, `Consortium`, `Pool` |
| PaidIndemnity | decimal(19,4) | 0.000 | 877 | 0.196 | measure | movement amount (incremental, signed, see 2.3) |
| OutstandingClaim | decimal(19,4) | 0.000 | 5 | 0.001 | measure | balance as at this movement |
| TotalIncurred | decimal(19,4) | 0.000 | 1914 | 0.428 | measure | Total Incurred. |
| PaidFees | decimal(19,4) | 0.000 | 295 | 0.066 | measure | movement amount |
| OutStandingFees | decimal(19,4) | 0.000 | 4 | 0.001 | measure | balance as at this movement |
| RecoverySalvage | decimal(19,4) | 0.000 | 1 | 0.000 | measure | mostly 0 |
| RecoverySubrogation | decimal(19,4) | 0.000 | 1 | 0.000 | measure | mostly 0 |
| RecoveryIndemnity | decimal(19,4) | 0.000 | 1 | 0.000 | measure | mostly 0 |
| RecoveryEstimated | decimal(19,4) | 0.000 | 1 | 0.000 | measure | mostly 0 |
| RiskCode | string | 0.000 | 1 | 0.000 | dimension | e.g. `V`, nullable |
| CurrencyCode | string | 0.000 | 3 | 0.001 | dimension | ISO 4217: USD, GBP, EUR (others allowed) |
| ActualSettlementDate | date | 0.010 | 21 | 0.005 | date | nullable |
| MovementDate | date | 0.000 | 21 | 0.005 | date | Movement Date. |
| IsActive | boolean | 0.000 | 2 | 0.000 | dimension | true only on the latest movement of the participation/section |
| PASPolicyId | int | 0.000 | 209 | 0.047 | fk | P A S Policy Id. |
| PASPolicySectionId | int | 0.000 | 209 | 0.047 | fk | P A S Policy Section Id. |
| LastUpdatedDate | timestamp | 0.000 | 21 | 0.005 | date | Last Updated Date. |
| ConsistencyGrade | string | 0.000 | 1 | 0.000 | dimension | `High` for clean rows |
| Error_Details | string | 1.000 | 0 | 0.000 | dimension | null for clean rows |
| IsInconsistent | int | 0.000 | 1 | 0.000 | dimension | 0 for clean rows |
| part_id | string | 0.000 | 447 | 0.100 | fk | LossKey segment 5: participation. |
| mv_id | string | 0.000 | 5 | 0.001 | dimension | LossKey segment 6: movement identifier. |
| interest | string | 0.000 | 3 | 0.001 | dimension | Lower-trimmed last LossKey segment. |

## Value distributions
* `GlobalClientId`: min 1001, max 2039
* `PolicyInception`: min 2021-01-01, max 2025-01-01
* `IncidentDate`: min 2021-02-15, max 2025-02-15
* `PaidIndemnity`: min -12000000.0000, max 12000000.0000, avg 4.07 (signed incremental movements)
* `OutstandingClaim`: min 0.0000, max 29400.0000, avg 15.21
* `TotalIncurred`: min -12006000.0000, max 12006000.0000, avg 41.47
* `PaidFees`: min -6000.0000, max 6000.0000, avg 10.67
* `OutStandingFees`: min 0.0000, max 600.0000, avg 11.52
* `Recovery*` (4 columns): all 0.0000
* `MovementDate`: min 2021-03-01, max 2026-01-15
* `PolicyInception` values: 2025-01-01 (926), 2024-01-01 (911), 2023-01-01 (894), 2021-01-01 (880), 2022-01-01 (860)
* `ClaimDescription` values: Container wet damage (synthetic) (4457), General average contribution (14)
* `ClaimStatus` values: Closed (4427), Open (44)
* `ClientName` top values: WTW Brokers London (2182), Prairie Grain Co (160), Various (62), then fictional cargo traders and WTW Brokers Singapore (60 each); `CleansedClientName` identical
* `LocationName` values: Canada to Finland (2242), Fictional Harbour Terminal (2229)
* `ParticipationType` values: UW (2239), Consortium (1121), Pool (1111)
* `OutStandingFees` values: 0.0000 (3129), 37.0000 (1338), 600.0000 (2), 400.0000 (2)
* `CurrencyCode` values: USD (1669), GBP (1542), EUR (1260)
* `IsActive` values: False (4016), True (455)
* `mv_id` values: 0002 (1338), 0001 (1338), 0000 (1338), 0003 (451), 0004 (6)
* `interest` values: cargo (1782), expenses (1347), general average (1342)
* Constant columns (1 distinct value): `source_catalog`, `source_schema`, `DataSourceInstanceId`, `ClassOfBusiness`, `ClaimType`, `ParticipationDescription`, `RecoverySalvage`, `RecoverySubrogation`, `RecoveryIndemnity`, `RecoveryEstimated`, `RiskCode`, `ConsistencyGrade`, `IsInconsistent`
* Always null: `IncidentEndDate`, `CATStartdate`, `CATEnddate`, `lloydscatastrophecode`, `Error_Details`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| LossId | crb_we_di_uat.raw.eclipse_loss.LossId | 0.0000 | one_to_one |

## Coded values
* `ClaimStatus`: Closed (4427), Open (44) - per comment
* `ParticipationType`: UW (2239), Consortium (1121), Pool (1111) - per comment
* `CurrencyCode`: USD (1669), GBP (1542), EUR (1260) - ISO 4217
* `mv_id`: 0002 (1338), 0001 (1338), 0000 (1338), 0003 (451), 0004 (6) - movement identifier per comment
* `interest`: cargo (1782), expenses (1347), general average (1342) - meaning: not confirmed
* `ClaimDescription`: Container wet damage (synthetic) (4457), General average contribution (14)
* `ClassOfBusiness`: Marine Cargo (4471); `ClaimType`: Cargo (4471); `RiskCode`: V (4471); `ConsistencyGrade`: High (4471)

## Lineage
upstream_tables 1, downstream_tables 5, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 8, users_30d 1.
Common join columns: brokerclaimnumber, currencycode, movementdate, paidfees, part_id, policynumber; common filter columns: interest, lastupdateddate, movementdate, mv_id, paidfees, paidindemnity, policynumber (from 8 sampled statements, 8 distinct shapes).

## Data quality flags
* `IncidentEndDate`, `CATStartdate`, `CATEnddate`, `lloydscatastrophecode`, `Error_Details` are always null
* 82 fewer rows than raw.eclipse_loss (4471 vs 4553); BrokerClaimNumber has 223 distinct values here vs 227 in raw, matching loss_claims
* Amounts are signed incremental movements in native currency

## Materialization signals
* hot_table (queries_30d 8, top ceil(15/4) by usage)
* filter_columns (categorical): interest, mv_id
