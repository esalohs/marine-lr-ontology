# 03 Regulatory Context — marine_cargo_loss_ratio

## Summary
Marine cargo sits in the Solvency II line of business "marine, aviation and transport insurance", and Lloyd's reports to the PRA as if it were a UK Solvency II firm. General average is adjusted under the York-Antwerp Rules, whose current version is YAR 2016. Lloyd's claims reporting keeps the original currency and requires explicit conversion where currencies differ, so multi-currency claims must be normalised before ratios are computed. The source data describes itself as synthetic (column comments state fictional descriptions and no real person data), so privacy rules do not bind this dataset, but the regulatory definitions still guide metric design.

## Findings

### General average: York-Antwerp Rules
* The current CMI-recommended version is the **York-Antwerp Rules 2016**, approved in New York in May 2016, with a technical correction made in 2022 ([York-Antwerp Rules (YAR) — CMI](https://comitemaritime.org/work/york-antwerp-rules-yar/)).
* Under YAR 2016 only losses, damages or expenses that are the direct consequence of the general average act are allowed as general average ([York-Antwerp Rules 2016 — CMI](https://comitemaritime.org/wp-content/uploads/2023/01/YAR-2016-English-with-Rule-XVII-correction-1.pdf#page=2)).
* GA adjustment takes time after the voyage; cargo interests provide security, typically an insurer's General Average Guarantee ([CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2)). This supports tracking GA claims as a separate, long-tail population.

### Subrogation
* Marine Insurance Act 1906 s.79: on paying a loss the insurer is subrogated to the rights and remedies of the assured ([Marine Insurance Act 1906, s.79](https://www.legislation.gov.uk/ukpga/Edw7/6/41/section/79/1991-02-01?view=plain)). Recoveries therefore reduce net loss.

### Solvency II / PRA line of business
* The PRA Solvency II taxonomy includes "Marine, aviation and transport insurance" as a distinct line of business ([PRA Rulebook: Solvency II Instrument 2024](https://www.bankofengland.co.uk/-/media/boe/files/prudential-regulation/policy-statement/2024/november/ps1524app6.pdf#page=237)).
* The Reporting Part of the PRA Rulebook sets which templates firms report ([Regulatory reporting - insurance sector — Bank of England](https://www.bankofengland.co.uk/prudential-regulation/regulatory-reporting/regulatory-reporting-insurance-sector)); EIOPA publishes the Solvency II framework and reporting taxonomy ([Solvency II — EIOPA](https://www.eiopa.europa.eu/browse/regulation-and-policy/solvency-ii_en); [Supervisory reporting — EIOPA](https://www.eiopa.europa.eu/tools-and-data/supervisory-reporting_en)).
* The PRA requires Lloyd's to report as if it were a UK Solvency II firm ([Solvency UK — Lloyd's](https://www.lloyds.com/market-resources/solvency-uk)); Lloyd's publishes market reporting guidance ([Reporting and Disclosure — Lloyd's](https://www.lloyds.com/market-resources/regulatory-information/solvency-ii/tools-and-resources/syndicate-workstreams/reporting-and-disclosure)).

### Currency handling in claims reporting
* Lloyd's Step B claims reporting captures Original Currency, Paid to Date, Paid in Year and Outstanding amount ([Solvency II Risk and Claims Service User Guide 2020 — Lloyd's](https://assets.lloyds.com/media/f8196a45-e357-44a5-b1a9-095008c38de1/Solvency%20II%20Risk%20and%20Claims%20Service%20User%20Guide%202020.pdf#page=19)). Where outstanding and paid-in-year amounts are in different currencies, outstanding is converted to the paid-in-year currency ([Solvency II Risk and Claims Service User Guide 2019 — Lloyd's](https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18)).

### Privacy
* Column comments in the source tables state that descriptions are fictional and claimant names are null with no real person data, i.e. the environment is synthetic. No privacy masking is needed for this dataset; a production deployment would need the owner's privacy review. (Source: table metadata, not web.)

## Relevance to the source tables
| Finding | Table / column | How it is used (measure, dimension, filter, page) |
|---|---|---|
| GA as separate population | `published.loss_claims.cause_of_loss_code`, `raw.eclipse_loss.ClaimType` | filter (EDA confirms code) |
| Subrogation / salvage recoveries | `raw.eclipse_loss.RecoverySubrogation`, `RecoverySalvage`, `RecoveryIndemnity`; `loss_claims_financial_detail.recovered_*` | net loss measure |
| Original currency + conversion | `currency_code` columns; `raw.fx_rates` | conversion; never sum across currencies unconverted |
| Line of business | `published.loss_claims.lob_id`, `coverage_type`, `raw.eclipse_loss.ClassOfBusiness`, `RiskCode` | dimension |
| Catastrophe coding | `raw.eclipse_loss.lloydscatastrophecode`, `CATStartdate`, `CATEnddate` | dimension / filter |

## Open questions
* Which FX rate type and date (transaction, valuation, or year-end) the business uses for the reported loss ratio.
* Whether regulatory (Solvency II) reporting outputs are in scope, or only management loss ratios.

## Sources
1. [York-Antwerp Rules (YAR) — CMI](https://comitemaritime.org/work/york-antwerp-rules-yar/) — Comité Maritime International
2. [York-Antwerp Rules 2016 — CMI](https://comitemaritime.org/wp-content/uploads/2023/01/YAR-2016-English-with-Rule-XVII-correction-1.pdf#page=2) — CMI, YAR 2016 (with correction)
3. [CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2) — CMI / IUMI
4. [Marine Insurance Act 1906, s.79](https://www.legislation.gov.uk/ukpga/Edw7/6/41/section/79/1991-02-01?view=plain) — legislation.gov.uk
5. [PRA Rulebook: Solvency II Instrument 2024](https://www.bankofengland.co.uk/-/media/boe/files/prudential-regulation/policy-statement/2024/november/ps1524app6.pdf#page=237) — Bank of England / PRA, November 2024
6. [Regulatory reporting - insurance sector — Bank of England](https://www.bankofengland.co.uk/prudential-regulation/regulatory-reporting/regulatory-reporting-insurance-sector) — Bank of England
7. [Solvency II — EIOPA](https://www.eiopa.europa.eu/browse/regulation-and-policy/solvency-ii_en) — EIOPA
8. [Supervisory reporting — EIOPA](https://www.eiopa.europa.eu/tools-and-data/supervisory-reporting_en) — EIOPA
9. [Solvency UK — Lloyd's](https://www.lloyds.com/market-resources/solvency-uk) — Lloyd's
10. [Reporting and Disclosure — Lloyd's](https://www.lloyds.com/market-resources/regulatory-information/solvency-ii/tools-and-resources/syndicate-workstreams/reporting-and-disclosure) — Lloyd's
11. [Solvency II Risk and Claims Service User Guide 2020 — Lloyd's](https://assets.lloyds.com/media/f8196a45-e357-44a5-b1a9-095008c38de1/Solvency%20II%20Risk%20and%20Claims%20Service%20User%20Guide%202020.pdf#page=19) — Lloyd's, 2020
12. [Solvency II Risk and Claims Service User Guide 2019 — Lloyd's](https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18) — Lloyd's, 2019
