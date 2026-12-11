---
term: Incurred Loss
synonyms: [incurred, total incurred, gross incurred loss]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Paid Loss, Outstanding Claim, Net Incurred Loss, Loss Ratio]
sources: ['https://content.naic.org/glossary-insurance-terms?id=37']
---
## Definition

Claims paid plus amounts reserved for future payment ([NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37)).

## Business context

The loss ratio numerator; in this domain it is gross of recoveries unless stated otherwise.

## Data usage

Source tables: published.loss_claims_financial_detail, published.claims_stats_policy_summary, raw.eclipse_loss

sum(incurred_total) in native currency_code per claim/participation (is_current rows), or incurred_usd at policy grain; convert before summing across currencies.
