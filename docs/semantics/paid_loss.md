---
term: Paid Loss
synonyms: [paid, paid to date, paid indemnity and fees]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Incurred Loss, Paid Loss Ratio]
sources: ['https://content.naic.org/glossary-insurance-terms?id=37', 'https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18']
---
## Definition

Amounts actually paid on claims; incurred is paid plus reserves ([NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37)). Lloyd's claims reporting captures paid to date and paid in year ([Lloyd's Solvency II Risk and Claims Service User Guide](https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18)).

## Business context

Measures cash out; used for paid loss ratios and development.

## Data usage

Source tables: published.loss_claims_financial_detail, transform.int__eclipse_participations_rebuilt, published.claims_stats_policy_summary

sum(paid_total), or paid_indemnity + paid_fees at participation grain; paid_usd at policy grain.
