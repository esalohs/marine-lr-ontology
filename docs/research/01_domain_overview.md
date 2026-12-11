# 01 Domain Overview — marine_cargo_loss_ratio

## Summary
Marine cargo insurance covers goods in transit (and incidental storage) and is commonly written as an open cover under which the insured declares shipments during the year at pre-agreed rates. In the London subscription market a single limit is shared horizontally by several carriers, each taking a line share, and claims are notified electronically by the broker to all subscribing carriers. The loss ratio for this domain is incurred loss over premium, where the two choices that move the answer are gross vs net of recoveries and deposit vs final adjusted premium. General average is a distinct claim population with long adjustment times. The source tables model policies (PAS), claims and participations (Eclipse-style), FX rates and data quality results.

## Findings

### Contract structure
* **Open cover / open policy.** A marine open cargo cover is an arrangement under which a syndicate provides the insured with a general grant of marine cargo insurance for its business, and the insured makes separate declarations under it during the year at pre-determined rates, terms and conditions ([Y3251 New Lloyd's Byelaws And Requirements](https://assets.lloyds.com/assets/y3251/1/Y3251.pdf#page=85)). IUMI notes that open policies are accounted for through declarations and may be issued against a sufficient deposit premium ([Guide to Marine Cargo Insurance — 4 Marine Open Policy](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=18)).
* **Deposit and adjustment premium.** Lloyd's gives an example of a cargo open cover where a deposit premium was charged at inception and the actual premium was established at the end of the cover period, with an additional premium charged ([UK insurance premium tax (IPT) rate change (2017)](https://assets.lloyds.com/media/941f441c-5094-4beb-98f2-e1d7581317a9/Y5070.pdf#page=4)); Lloyd's definitions list deposit and adjustment premiums as recognised premium types ([Definitions — Lloyd's](https://www.lloyds.com/market-resources/requirements-and-standards/lloyds-requirements-of-the-council/operating-at-lloyds/definitions)).
* **Conveyance limit.** Cargo certificates express the limit per conveyance, e.g. a stated amount "in all by any one steamer and/or conveyances" ([Y3851 Lloyd's Certificates Of Insurance](https://assets.lloyds.com/media/8144d4ca-7c48-4ecf-84be-57bbfb0fe2f6/Y3851.pdf#page=4)). Cargo cover extends to storage for up to 60 days, after which it is treated as standalone storage cover ([Marine — Lloyd's Crystal risk location guidance](https://www.lloyds.com/market-resources/tools/crystal-plus/risk-location-guidance/class-of-business/marine)). This is why claims are grouped by conveyance (vessel/voyage) or by storage location rather than by event.
* **Institute Cargo Clauses.** ICC (A), (B) and (C) all cover general average and salvage; (A) is the broadest ([Guide to Marine Cargo Insurance](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=30); [Institute Cargo Clauses (A) (1/1/09)](https://assets.lloyds.com/assets/pdf-how-we-train-and-examine-lloyds-agents-2019-sept-cargo-claims-and-recoveries-manual/1/pdf-how-we-train-and-examine-lloyds-agents-2019-Sept-Cargo-Claims-and-Recoveries-Manual.pdf#page=133)).

### Loss types
* **General average (GA)** arises when ship and cargo face a common danger and part of the ship or cargo is intentionally sacrificed or extra expenditure is incurred to avoid it ([Guide to Marine Cargo Insurance](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=68)). The final adjustment usually takes some time after the voyage, and cargo interests provide security (commonly an insurer's General Average Guarantee) in the meantime ([CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2)).
* **Particular average** is a partial loss; **sue and labour** are expenses incurred by the assured to avert or minimise an insured loss; **salvage charges** are payable to a voluntary salvor ([Guide to Marine Cargo Insurance](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=69)).
* **Subrogation.** On payment the insurer is subrogated to all the rights and remedies of the assured ([Marine Insurance Act 1906, s.79](https://www.legislation.gov.uk/ukpga/Edw7/6/41/section/79/1991-02-01?view=plain)).

### Market structure and stakeholders
* In the subscription market several insurers each subscribe part of one risk, and all are notified of a claim at the same time as the lead ([Claims Q and A - Brokers - Lloyd's](https://www.lloyds.com/about-lloyds/our-market/claims/claims-q-and-a-brokers)). The **signed line** is the share actually accepted, which can be lower than the written line ([Lloyd's Coverholder Reporting Standards v5.2](https://assets.lloyds.com/assets/y5261-lloyd-s-coverholder-reporting-standards-version-5-2/1/Y5261%20Lloyd%E2%80%99s%20Coverholder%20Reporting%20Standards%20Version%205.2.pdf#page=8)).
* Brokers send claims data (client, policy reference, date of loss, loss location) electronically from their own systems; the broker claim reference is a key matching field ([London Market Standard Claims Message](https://assets.lloyds.com/media/a58b290c-0451-4db5-94f4-20a08050cb14/LIMCLM_%28CLMLRC%29_Carrier_Claim_Notification_LIRMA_March_2023.pdf#page=61)).
* Stakeholders: insured (cargo owner/trader), broker (placement and claim notification), lead and following carriers, average adjusters (GA), claims and underwriting teams, actuarial/reserving.

### Core entities and data model
Policy (inception, expiry, premium, share) -> Claim (per policy, broker claim reference, loss date, location/conveyance, status) -> Participation / movement (per carrier share and currency: paid, outstanding, recoveries) -> FX rate (to a reporting currency). Insured and broker parties are separate entities.

## Relevance to the source tables
| Finding | Table / column | How it is used (measure, dimension, filter, page) |
|---|---|---|
| Open cover, premium | `raw.pas_policy.gross_premium`, `inception`, `expiration` | premium denominator; policy period dimension |
| Line share | `raw.pas_policy.hereto_share_pct`, `claims_stats_*.hereto_share_pct` | share dimension / scaling factor |
| Claim grouping by conveyance / location | `published.loss_claims.risk_location_id`, `raw.eclipse_loss.LocationName`, `DetailedLossLocation` | dimension |
| Broker claim reference | `published.loss_claims.broker_claim_number` | claim key, count distinct |
| Participations | `transform.int__eclipse_participations_rebuilt`, `published.loss_claims_financial_detail.claim_party_role_relationship_id` | participation grain |
| Recoveries (salvage, subrogation) | `raw.eclipse_loss.RecoverySalvage`, `RecoverySubrogation`; `loss_claims_financial_detail.recovered_*` | gross vs net filter / measure |
| General average | `published.loss_claims.cause_of_loss_code`, `raw.eclipse_loss.ClaimType` (coded, EDA) | population filter |
| Insured vs broker party | `raw.client_party.is_broker_office`, `loss_claims.client_party_id` | dimension |
| Multi-currency | `raw.fx_rates`, `currency_code` columns | conversion |

Table names are given as `schema.table`; the catalog is resolved from the run configuration.

## Open questions
* Which coded value (cause of loss or claim type) identifies general average claims (EDA).
* Whether `gross_premium` is deposit or final adjusted premium; no deposit/adjustment split is visible in the metadata.
* Whether amounts in the claims tables are 100% or carrier-share (signed line) values.

## Sources
1. [Y3251 New Lloyd's Byelaws And Requirements](https://assets.lloyds.com/assets/y3251/1/Y3251.pdf#page=85) — Lloyd's
2. [Guide to Marine Cargo Insurance](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=18) — IUMI, 2025
3. [UK insurance premium tax (IPT) rate change (2017)](https://assets.lloyds.com/media/941f441c-5094-4beb-98f2-e1d7581317a9/Y5070.pdf#page=4) — Lloyd's market bulletin
4. [Definitions — Lloyd's](https://www.lloyds.com/market-resources/requirements-and-standards/lloyds-requirements-of-the-council/operating-at-lloyds/definitions) — Lloyd's
5. [Y3851 Lloyd's Certificates Of Insurance](https://assets.lloyds.com/media/8144d4ca-7c48-4ecf-84be-57bbfb0fe2f6/Y3851.pdf#page=4) — Lloyd's
6. [Marine — Lloyd's Crystal risk location guidance](https://www.lloyds.com/market-resources/tools/crystal-plus/risk-location-guidance/class-of-business/marine) — Lloyd's
7. [Institute Cargo Clauses (A) (1/1/09)](https://assets.lloyds.com/assets/pdf-how-we-train-and-examine-lloyds-agents-2019-sept-cargo-claims-and-recoveries-manual/1/pdf-how-we-train-and-examine-lloyds-agents-2019-Sept-Cargo-Claims-and-Recoveries-Manual.pdf#page=133) — Lloyd's, 2019
8. [CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2) — CMI / IUMI
9. [Marine Insurance Act 1906, s.79](https://www.legislation.gov.uk/ukpga/Edw7/6/41/section/79/1991-02-01?view=plain) — legislation.gov.uk
10. [Claims Q and A - Brokers - Lloyd's](https://www.lloyds.com/about-lloyds/our-market/claims/claims-q-and-a-brokers) — Lloyd's
11. [Lloyd's Coverholder Reporting Standards v5.2](https://assets.lloyds.com/assets/y5261-lloyd-s-coverholder-reporting-standards-version-5-2/1/Y5261%20Lloyd%E2%80%99s%20Coverholder%20Reporting%20Standards%20Version%205.2.pdf#page=8) — Lloyd's
12. [London Market Standard Claims Message](https://assets.lloyds.com/media/a58b290c-0451-4db5-94f4-20a08050cb14/LIMCLM_%28CLMLRC%29_Carrier_Claim_Notification_LIRMA_March_2023.pdf#page=61) — Lloyd's / LIRMA, March 2023
