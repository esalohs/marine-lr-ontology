# Profile: crb_we_di_uat.raw.eclipse_loss

* Rows: 4553 | Size: 154517 | Files: 1 | Figures: exact
* Grain: one row per Eclipse loss movement | Primary key: LossId (verified by pattern C: 0 duplicate rows) | Role: fact
* Update cadence: static / ad hoc batch load (2 data commits: CREATE OR REPLACE TABLE, WRITE), last write 2026-12-10 21:15:24 (DESCRIBE HISTORY)

## Columns
| column | type | null_rate | distinct | uniqueness_ratio | role (key, fk, measure, dimension, date, text) | comment |
|---|---|---|---|---|---|---|
| LossId | string | 0.000 | 4553 | 1.000 | key | sensitive (values withheld). unique per row |
| LossKey | string | 0.000 | 4553 | 1.000 | fk | sensitive (values withheld). pipe-delimited, see 2.2 |
| DataSourceInstanceId | int | 0.000 | 1 | 0.000 | fk | always 50000 (Eclipse) for this use case; partition column |
| GlobalClientId | int | 0.000 | 43 | 0.009 | fk | stable per insured |
| PolicyNumber | string | 0.000 | 209 | 0.046 | fk | e.g. `91001M21` = 5-digit programme + `M` + 2-digit year |
| PolicyInception | date | 0.000 | 5 | 0.001 | date | Policy Inception. |
| PolicyExpiration | date | 0.000 | 5 | 0.001 | date | inception + 1 year - 1 day |
| CarrierClaimNumber | string | 0.000 | 447 | 0.098 | fk | insurer reference, may be null |
| BrokerClaimNumber | string | 0.000 | 227 | 0.050 | fk | long form `B0801` + PolicyNumber + 3 letters |
| ClaimDescription | string | 0.000 | 2 | 0.000 | dimension | short free text ("Wet damage", "Container rejection claim") |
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
| PaidIndemnity | decimal(19,4) | 0.000 | 877 | 0.193 | measure | movement amount (incremental, signed, see 2.3) |
| OutstandingClaim | decimal(19,4) | 0.000 | 5 | 0.001 | measure | balance as at this movement |
| TotalIncurred | decimal(19,4) | 0.000 | 1914 | 0.420 | measure | Total Incurred. |
| PaidFees | decimal(19,4) | 0.000 | 295 | 0.065 | measure | movement amount |
| OutStandingFees | decimal(19,4) | 0.000 | 4 | 0.001 | measure | balance as at this movement |
| RecoverySalvage | decimal(19,4) | 0.000 | 1 | 0.000 | measure | mostly 0 |
| RecoverySubrogation | decimal(19,4) | 0.000 | 1 | 0.000 | measure | mostly 0 |
| RecoveryIndemnity | decimal(19,4) | 0.000 | 1 | 0.000 | measure | mostly 0 |
| RecoveryEstimated | decimal(19,4) | 0.000 | 1 | 0.000 | measure | mostly 0 |
| RiskCode | string | 0.000 | 1 | 0.000 | dimension | e.g. `V`, nullable |
| CurrencyCode | string | 0.000 | 3 | 0.001 | dimension | ISO 4217: USD, GBP, EUR (others allowed) |
| ActualSettlementDate | date | 0.014 | 21 | 0.005 | date | nullable |
| MovementDate | date | 0.000 | 21 | 0.005 | date | Movement Date. |
| IsActive | boolean | 0.000 | 2 | 0.000 | dimension | true only on the latest movement of the participation/section |
| PASPolicyId | int | 0.000 | 209 | 0.046 | fk | P A S Policy Id. |
| PASPolicySectionId | int | 0.000 | 209 | 0.046 | fk | P A S Policy Section Id. |
| LastUpdatedDate | timestamp | 0.000 | 21 | 0.005 | date | Last Updated Date. |
| ConsistencyGrade | string | 0.000 | 1 | 0.000 | dimension | `High` for clean rows |
| Error_Details | string | 1.000 | 0 | 0.000 | dimension | null for clean rows |
| IsInconsistent | int | 0.000 | 1 | 0.000 | dimension | 0 for clean rows |

## Value distributions
* `GlobalClientId`: min 1001, max 2039
* `PolicyInception`: min 2021-01-01, max 2025-01-01
* `IncidentDate`: min 2021-02-15, max 2025-02-15
* `DateClaimOpened`: min 2021-02-20, max 2025-02-20
* `PaidIndemnity`: min -12000000.0000, max 12000000.0000, avg 4.00 (signed incremental movements)
* `OutstandingClaim`: min 0.0000, max 29400.0000, avg 19.11
* `TotalIncurred`: min -12006000.0000, max 12006000.0000, avg 45.44
* `PaidFees`: min -6000.0000, max 6000.0000, avg 10.61
* `OutStandingFees`: min 0.0000, max 600.0000, avg 11.73
* `Recovery*` (4 columns): all 0.0000
* `MovementDate`: min 2021-03-01, max 2026-01-15 (21 distinct)
* `ActualSettlementDate`: min 2021-03-01, max 2026-01-15
* `PolicyInception` values: 2024-01-01 (953), 2023-01-01 (934), 2025-01-01 (926), 2021-01-01 (880), 2022-01-01 (860)
* `ClaimDescription` values: Container wet damage (synthetic) (4539), General average contribution (14)
* `ClaimStatus` values: Closed (4487), Open (66)
* `ClientName` top values: WTW Brokers London (2182), Prairie Grain Co (160), Various (104), WTW Brokers Singapore (100), then fictional cargo traders (60 each); `CleansedClientName` has the same distribution
* `LocationName` values: Canada to Finland (2282), Fictional Harbour Terminal (2271); `DetailedLossLocation` identical
* `ParticipationName` values: Harbour Lantern Marine Ltd (fictional) (2280), Syndicate 9997 Foxtail Marine (fictional) (2273)
* `ParticipationType` values: UW (2280), Consortium (1141), Pool (1132)
* `OutStandingFees` values: 0.0000 (3185), 37.0000 (1362), 600.0000 (3), 400.0000 (3)
* `CurrencyCode` values: USD (1689), GBP (1564), EUR (1300)
* `IsActive` values: False (4088), True (465)
* Constant columns (1 distinct value): `DataSourceInstanceId`, `ClassOfBusiness`, `ClaimType`, `ParticipationDescription`, `RecoverySalvage`, `RecoverySubrogation`, `RecoveryIndemnity`, `RecoveryEstimated`, `RiskCode`, `ConsistencyGrade`, `IsInconsistent`
* Always null: `IncidentEndDate`, `CATStartdate`, `CATEnddate`, `lloydscatastrophecode`, `Error_Details`

## Keys and joins
| column | references | orphan_rate | verified_cardinality |
|---|---|---|---|
| PASPolicyId | crb_we_di_uat.raw.pas_policy.policy_id | 0.0000 | many_to_one |
| PolicyNumber | crb_we_di_uat.raw.pas_policy.policy_number | 0.0000 | many_to_one |
| BrokerClaimNumber | crb_we_di_uat.published.loss_claims.broker_claim_number | 0.0180 | many_to_one |
| GlobalClientId | crb_we_di_uat.raw.client_party.global_party_id | 0.0000 | many_to_many |
| LossId (referenced) | from crb_we_di_uat.transform.stg__eclipse_loss.LossId | unreferenced 0.0180 | one_to_one (as right side) |
| CurrencyCode | crb_we_di_uat.raw.fx_rates.currency_code | 0.0000 | many_to_many (use the as-of lookup) |

## Coded values
* `ClaimStatus`: Closed (4487), Open (66) - per comment
* `ClaimDescription`: Container wet damage (synthetic) (4539), General average contribution (14) - candidate general average flag (meaning not confirmed by a source)
* `ClassOfBusiness`: Marine Cargo (4553)
* `ClaimType`: Cargo (4553) - constant; it cannot identify general average claims
* `ParticipationType`: UW (2280), Consortium (1141), Pool (1132) - per comment
* `RiskCode`: V (4553) - meaning: not confirmed
* `CurrencyCode`: USD (1689), GBP (1564), EUR (1300) - ISO 4217
* `ConsistencyGrade`: High (4553)

## Lineage
upstream_tables 0, downstream_tables 1, entity_types 2, last_seen 2026-12-10 21:36:28 (last 90 days; counts only)

## Usage
queries_30d 1, users_30d 1.
Common join/filter columns: skipped (usage sample not diverse: 1 distinct query shapes)

## Data quality flags
* `IncidentEndDate`, `CATStartdate`, `CATEnddate`, `lloydscatastrophecode`, `Error_Details` are always null
* 82 orphan rows (0.0180) on BrokerClaimNumber = broker_claim_number to loss_claims (227 distinct broker claim numbers vs 223 in loss_claims; loss_claims excludes short-form duplicates per its comment)
* The same 82 rows are absent from stg__eclipse_loss (4553 vs 4471 rows; 82 of 4553 LossIds unreferenced)
* Amounts are signed incremental movements in native currency; summing raw rows without the movement logic double counts (rebuilt tables apply it)

## Materialization signals
* fan_out (one side of none; this is the many side of pas_policy and loss_claims joins, up to 86 / 40 rows per key)
* fan_out (many_to_many GlobalClientId = global_party_id)
* fan_out (many_to_many CurrencyCode = currency_code)
