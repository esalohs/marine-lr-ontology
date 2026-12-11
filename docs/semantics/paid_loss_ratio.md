---
term: Paid Loss Ratio
synonyms: [paid LR]
domain: marine_cargo_loss_ratio
subdomain: loss_ratio
related_terms: [Loss Ratio, Paid Loss]
sources: ['https://assets.lloyds.com/assets/pdf-core-market-returns-cmr-cmr-guidebook/1/CMR-Guidebook.pdf#page=43', 'https://content.naic.org/glossary-insurance-terms?id=37']
---
## Definition

Paid losses divided by earned premium; the paid counterpart of the incurred loss ratio ([Lloyd's CMR Guidebook](https://assets.lloyds.com/assets/pdf-core-market-returns-cmr-cmr-guidebook/1/CMR-Guidebook.pdf#page=43)).

## Business context

Used for immature years and to compare with regions that report on a paid basis.

## Data usage

Source tables: published.claims_stats_policy_summary

Proxy: gross (written) premium instead of earned premium.

sum(paid_usd) / sum(gross_premium_usd).
