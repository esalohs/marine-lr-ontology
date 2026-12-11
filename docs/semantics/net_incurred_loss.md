---
term: Net Incurred Loss
synonyms: [incurred net of recoveries, net loss]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Incurred Loss, Recovery, Net Loss Ratio]
sources: ['https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm']
---
## Definition

Gross incurred losses less salvage and subrogation recoveries ([Exhibit 99 - SEC filing](https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm)).

## Business context

One of the two choices that move the marine cargo loss ratio.

## Data usage

Source tables: published.loss_claims_financial_detail, raw.eclipse_loss

sum(incurred_total) - sum(recovered_total) per currency.
