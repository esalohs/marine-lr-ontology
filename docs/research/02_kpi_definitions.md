# 02 KPI Definitions — marine_cargo_loss_ratio

## Summary
The headline KPI is the loss ratio: incurred losses over earned premium ([Glossary of Insurance Terms — NAIC](https://content.naic.org/glossary-insurance-terms?id=37)). Incurred losses are paid plus amounts reserved for future payment (same source). For marine cargo the two decisions that move the result are gross vs net of salvage and subrogation recoveries ([Exhibit 99 — SEC filing](https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm)) and deposit vs final adjusted premium on open covers ([UK insurance premium tax (IPT) rate change (2017)](https://assets.lloyds.com/media/941f441c-5094-4beb-98f2-e1d7581317a9/Y5070.pdf#page=4)). The source tables carry gross premium, paid, outstanding and recovery amounts in native currency plus FX rates, but no earned-premium or deposit/adjustment split, so premium-based KPIs are proxies on gross premium.

## Findings

### KPI table
| kpi | formula | numerator | denominator | grain | time_period | source | candidate_tables | proxy |
|---|---|---|---|---|---|---|---|---|
| Loss Ratio | incurred losses / earned premium | paid + outstanding (case reserves), reporting currency | earned premium | policy, aggregated to portfolio | underwriting year (or accident year) at a valuation date | [NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37) | `published.claims_stats_policy_summary`, `raw.pas_policy`, `published.loss_claims_financial_detail`, `raw.fx_rates` | yes: gross (written) premium instead of earned premium; incurred excludes IBNR |
| Gross Incurred Loss | paid + outstanding, before recoveries | paid + outstanding | — | claim / participation / currency | valuation date | [NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37) | `published.loss_claims_financial_detail`, `transform.int__eclipse_participations_rebuilt` | no |
| Net Incurred Loss | gross incurred − salvage and subrogation recoveries | gross incurred − recoveries | — | claim / participation / currency | valuation date | [Exhibit 99 — SEC filing](https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm) | `published.loss_claims_financial_detail` (`recovered_*`), `raw.eclipse_loss` (`RecoverySalvage`, `RecoverySubrogation`) | no |
| Net Loss Ratio | net incurred loss / earned premium | net incurred | earned premium | policy / portfolio | underwriting year | [Exhibit 99 — SEC filing](https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm) | as Loss Ratio plus recovery columns | yes: gross (written) premium instead of earned premium |
| Paid Loss Ratio | paid losses / earned premium | paid (indemnity + fees) | earned premium | policy / portfolio | underwriting year | [CMR Guidebook — Lloyd's](https://assets.lloyds.com/assets/pdf-core-market-returns-cmr-cmr-guidebook/1/CMR-Guidebook.pdf#page=43) | `published.claims_stats_policy_summary` (`paid_usd`, `gross_premium_usd`) | yes: gross (written) premium instead of earned premium |
| Outstanding Claims | case reserve balance at valuation | outstanding amounts | — | claim / participation / currency | valuation date | [NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37) | `published.loss_claims_financial_detail.outstanding_*`, `published.claims_stats_claim_lines.outstanding` | no |
| Earned Premium | premium attributable to coverage already provided | earned portion of premium | — | policy | period | [NAIC PFR-24](https://content.naic.org/sites/default/files/pfr-24.pdf#page=18) | `raw.pas_policy` (`gross_premium`, `inception`, `expiration`) | yes: pro-rata of gross premium over policy days; no deposit/adjustment data |
| Written (Gross) Premium | premium on policies written in the period | gross premium | — | policy | underwriting year | [NAIC Glossary](https://content.naic.org/es/node/11821) | `raw.pas_policy.gross_premium`, `published.claims_stats_policy_summary.gross_premium_usd` | no |
| Adjustment Premium | final premium on declarations − deposit premium | final adjusted premium − deposit | — | open cover | policy year end | [UK IPT rate change (2017) — Lloyd's](https://assets.lloyds.com/media/941f441c-5094-4beb-98f2-e1d7581317a9/Y5070.pdf#page=4) | — | not computable |
| Claim Frequency | claims / exposure | count of distinct claims | exposure (policies) | policy / portfolio | underwriting year | [NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37) | `published.claims_stats_policy_summary.claims_count`, `published.loss_claims`, `published.claim_policy` | yes: claims per policy, not per exposure unit (declared value) |
| Claim Severity | losses / claims | incurred losses | count of distinct claims | portfolio / segment | underwriting or accident year | [Exhibit 99 — SEC filing (2005)](https://www.sec.gov/Archives/edgar/data/80661/000095015205005462/l14442aexv99.htm) | `published.claims_stats_policy_summary` (`incurred_usd`, `claims_count`) | no |
| General Average Loss Ratio | GA incurred / earned premium, tracked as its own population | incurred on GA claims | earned premium | portfolio | underwriting year | [CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2) | `published.loss_claims` (`cause_of_loss_code`), `raw.eclipse_loss` (`ClaimType`) | yes: GA population from a coded column pending EDA; gross premium denominator |

### Notes on formulas
* **Incurred** = paid + case reserves (+ IBNR in broad reserving usage) ([NAIC Auto Insurance Database — Terms and Calculations](https://content.naic.org/sites/default/files/publication-aut-pb-auto-insurance-database.pdf?lv=true#page=7)). The source tables have no IBNR, so incurred here is reported incurred.
* **Accident year** groups losses by year of occurrence; Lloyd's accident-year ratios exclude prior-year development ([CMR Guidebook — Lloyd's](https://assets.lloyds.com/assets/pdf-core-market-returns-cmr-cmr-guidebook/1/CMR-Guidebook.pdf#page=43)). **Policy / underwriting year** groups premium and losses by the 12-month period in which policies were written ([2025 Commercial Liability Insurance Report — SC DOI](https://doi.sc.gov/DocumentCenter/View/15231/2025-Commercial-Liability-Insurance-Report#page=5)). IUMI cargo loss ratios are published by underwriting year as paid + outstanding over gross premium ([Global Marine Insurance Report 2024 — IUMI](https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22)).
* **Currency.** Claims are held in native currency; convert both numerator and denominator to one reporting currency before dividing ([Solvency II Risk and Claims Service User Guide 2019 — Lloyd's](https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18)).
* **Claim count** in this domain is per conveyance claim (broker claim reference), not per event: the limit attaches per conveyance ([Y3851 Lloyd's Certificates Of Insurance](https://assets.lloyds.com/media/8144d4ca-7c48-4ecf-84be-57bbfb0fe2f6/Y3851.pdf#page=4)).

## Relevance to the source tables
| Finding | Table / column | How it is used (measure, dimension, filter, page) |
|---|---|---|
| Loss ratio (precomputed) | `published.claims_stats_policy_summary.loss_ratio`, `incurred_usd`, `gross_premium_usd` | measure (recompute as ratio of sums, never average the per-policy ratio) |
| Paid / outstanding | `loss_claims_financial_detail.paid_total`, `outstanding_total`, `incurred_total` | measures |
| Recoveries | `loss_claims_financial_detail.recovered_total`, `recovered_claim` | gross vs net measure |
| Current row | `loss_claims_financial_detail.is_current`, `valued_as_of` | filter / valuation dimension |
| Premium | `raw.pas_policy.gross_premium`, `currency_code` | denominator |
| FX | `raw.fx_rates.rate_to_usd`, `rate_type`, `effective_date` | conversion |
| Fee vs claim | `published.claims_stats_claim_lines.kind` | dimension |
| Claims count | `claims_stats_policy_summary.claims_count`, `loss_claims.broker_claim_number` | measure |

## Open questions
* Is `gross_premium` the deposit or the final adjusted premium (owner)?
* Are paid/outstanding amounts 100% or the carrier's share (`hereto_share_pct`)?
* Which coded value identifies general average claims (EDA)?

## Sources
1. [Glossary of Insurance Terms — NAIC](https://content.naic.org/glossary-insurance-terms?id=37) — NAIC
2. [Glossary of Insurance Terms (premiums written) — NAIC](https://content.naic.org/es/node/11821) — NAIC
3. [NAIC PFR-24](https://content.naic.org/sites/default/files/pfr-24.pdf#page=18) — NAIC
4. [NAIC Auto Insurance Database — Terms and Calculations](https://content.naic.org/sites/default/files/publication-aut-pb-auto-insurance-database.pdf?lv=true#page=7) — NAIC
5. [CMR Guidebook — Lloyd's](https://assets.lloyds.com/assets/pdf-core-market-returns-cmr-cmr-guidebook/1/CMR-Guidebook.pdf#page=43) — Lloyd's
6. [Exhibit 99 — SEC filing](https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm) — SEC EDGAR, 2003
7. [Exhibit 99 — SEC filing (2005)](https://www.sec.gov/Archives/edgar/data/80661/000095015205005462/l14442aexv99.htm) — SEC EDGAR, 2005
8. [2025 Commercial Liability Insurance Report — SC DOI](https://doi.sc.gov/DocumentCenter/View/15231/2025-Commercial-Liability-Insurance-Report#page=5) — South Carolina Department of Insurance
9. [Global Marine Insurance Report 2024 — IUMI](https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22) — IUMI
10. [UK insurance premium tax (IPT) rate change (2017)](https://assets.lloyds.com/media/941f441c-5094-4beb-98f2-e1d7581317a9/Y5070.pdf#page=4) — Lloyd's
11. [CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2) — CMI / IUMI
12. [Solvency II Risk and Claims Service User Guide 2019 — Lloyd's](https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18) — Lloyd's
13. [Y3851 Lloyd's Certificates Of Insurance](https://assets.lloyds.com/media/8144d4ca-7c48-4ecf-84be-57bbfb0fe2f6/Y3851.pdf#page=4) — Lloyd's
