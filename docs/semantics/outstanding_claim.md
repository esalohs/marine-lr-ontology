---
term: Outstanding Claim
synonyms: [case reserve, outstanding, OS]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Incurred Loss, Paid Loss]
sources: ['https://content.naic.org/glossary-insurance-terms?id=37', 'https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18']
---
## Definition

The amount reserved for future payment on a reported claim; part of incurred ([NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37)). Lloyd's reporting converts outstanding to the paid-in-year currency where they differ ([Lloyd's Solvency II Risk and Claims Service User Guide](https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18)).

## Business context

Drives the gap between paid and incurred; large for open and general average claims.

## Data usage

Source tables: published.loss_claims_financial_detail, published.claims_stats_claim_lines, transform.int__eclipse_participations_rebuilt

sum(outstanding_total) per currency at valuation (is_current rows).
