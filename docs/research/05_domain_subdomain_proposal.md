# 05 Domain / Subdomain Proposal — marine_cargo_loss_ratio

## Proposed domain
* Name: marine_cargo_loss_ratio
* Description: Marine cargo policies, conveyance-grouped claims and participations, recoveries, premium and FX, measured as incurred loss over premium on gross/net and deposit/adjusted bases.

## Subdomains
| subdomain | description | source tables | candidate metric views | glossary terms |
|---|---|---|---|---|
| loss_ratio | Policy-level and portfolio loss ratio results at a valuation date (incurred, paid, premium in reporting currency) | `published.claims_stats_policy_summary`, `published.claims_stats_claim_lines`, `raw.fx_rates` (shared) | mv_marine_cargo_loss_ratio_policy, mv_marine_cargo_claim_lines | Loss Ratio, Net Loss Ratio, Paid Loss Ratio, General Average Loss Ratio, Claim Severity, Claim Frequency, Underwriting Year, Accident Year, Valuation Date, Reporting Currency Conversion |
| claims | Claims, participations and financial movements by claim, carrier share and currency; recoveries; general average population | `published.loss_claims`, `published.loss_claims_financial_detail`, `raw.eclipse_loss`, `transform.stg__eclipse_loss`, `transform.int__eclipse_claims_rebuilt`, `transform.int__eclipse_participations_rebuilt`, `raw.fx_rates` (shared), `raw.client_party` (shared) | mv_marine_cargo_claims_financials, mv_marine_cargo_participations | Incurred Loss, Outstanding Claim, Paid Loss, Net Incurred Loss, Recovery, Subrogation, Salvage, General Average, Particular Average, Sue and Labour, Broker Claim Reference, Claim Status, Conveyance Limit |
| underwriting | Policies, insured parties and premium (open covers, deposit vs adjusted premium, line share) | `raw.pas_policy`, `published.claim_policy`, `raw.client_party` (shared) | mv_marine_cargo_policy_premium | Gross Written Premium, Earned Premium, Deposit Premium, Adjustment Premium, Open Cover, Line Share, Subscription Market, Institute Cargo Clauses |
| data_quality | Contract, reconciliation test and report-parse results that certify the published tables | `published.contract_check_results`, `published.test_results`, `published.report_parse_results` | mv_marine_cargo_data_quality | (none from web research) |

Table names are `schema.table`; the catalog comes from the run configuration.

## Shared dimensions
| table | used by subdomains | home subdomain (tie-break) |
|---|---|---|
| `raw.fx_rates` | loss_ratio, claims | claims |
| `raw.client_party` | claims, underwriting | claims |

Tie-break counts from the KPI table in `02`: `raw.fx_rates` is needed for currency conversion by every claims-amount KPI (Gross/Net Incurred, Outstanding) and by the loss ratio KPIs; claims has more KPIs that convert native amounts, with loss ratio KPIs reading precomputed USD columns, so claims is home. `raw.client_party` is joined from `published.loss_claims.client_party_id` (insured party) and relates to insured names on `raw.pas_policy`; no KPI in `02` requires it; on the tie, the first-listed subdomain using it (claims) is home.

## Rationale
* The domain context separates the numerator (claims, grouped by conveyance, gross vs net of recoveries) from the denominator (premium, deposit vs final adjusted) ([02 KPI definitions](02_kpi_definitions.md)); the claims and underwriting subdomains mirror that split, and loss_ratio holds the precomputed policy-level results that combine both.
* Loss ratio is defined as incurred losses over earned premium ([Glossary of Insurance Terms — NAIC](https://content.naic.org/glossary-insurance-terms?id=37)), and IUMI publishes cargo results by underwriting year as paid + outstanding over gross premium ([Global Marine Insurance Report 2024 — IUMI](https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22)), so a dedicated loss_ratio subdomain matches how results are reported.
* General average stays in claims as a filtered population rather than its own subdomain: it is a claim type ([Guide to Marine Cargo Insurance — IUMI](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=68)) with no separate source table.
* data_quality tables are operational and not business KPIs; they are kept separate so agents can exclude them.
* With 15 tables and about 6 candidate metric views, no subdomain approaches `max_metric_views_per_agent` (30); one agent is expected (PROJECT_MEMORY decision 1).

## Alternatives considered
* **Single subdomain.** Simpler, but loses the numerator/denominator split that the domain context says drives the answer.
* **Separate general_average subdomain.** Rejected: no GA-specific table; the GA population is identified by a coded column confirmed in EDA.

## Owner decisions needed
* [ ] Create the domain and subdomains in UC (opt-in)
* [ ] Confirm whether `raw.pas_policy.gross_premium` is deposit or final adjusted premium
* [ ] Confirm whether data_quality tables should be exposed to the Genie Agent at all

## Sources
1. [Glossary of Insurance Terms — NAIC](https://content.naic.org/glossary-insurance-terms?id=37) — NAIC
2. [Global Marine Insurance Report 2024 — IUMI](https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22) — IUMI
3. [Guide to Marine Cargo Insurance — IUMI](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=68) — IUMI, 2025
