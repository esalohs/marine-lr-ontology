---
term: Accident Year
synonyms: [loss year, occurrence year]
domain: marine_cargo_loss_ratio
subdomain: loss_ratio
related_terms: [Underwriting Year]
sources: ['https://assets.lloyds.com/assets/pdf-core-market-returns-cmr-cmr-guidebook/1/CMR-Guidebook.pdf#page=43']
---
## Definition

Groups losses by the year the accident occurred; Lloyd's accident-year ratios exclude prior-year development ([Lloyd's CMR Guidebook](https://assets.lloyds.com/assets/pdf-core-market-returns-cmr-cmr-guidebook/1/CMR-Guidebook.pdf#page=43)).

## Business context

Alternative cohort to underwriting year.

## Data usage

Source tables: published.loss_claims, published.claims_stats_claim_lines

year(accident_date) / year(loss_date).
