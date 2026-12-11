---
term: Net Loss Ratio
synonyms: [loss ratio net of recoveries, net LR]
domain: marine_cargo_loss_ratio
subdomain: loss_ratio
related_terms: [Loss Ratio, Net Incurred Loss, Recovery]
sources: ['https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm', 'https://content.naic.org/glossary-insurance-terms?id=37']
---
## Definition

Net incurred losses (gross incurred less salvage and subrogation recoveries) divided by earned premium ([Exhibit 99 - SEC filing](https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm); [NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37)).

## Business context

Shows the result after recoveries; differs from the gross loss ratio where salvage or third-party recoveries are material.

## Data usage

Source tables: published.loss_claims_financial_detail, raw.pas_policy, raw.fx_rates

Proxy: gross (written) premium instead of earned premium.

(sum(incurred_total) - sum(recovered_total)) converted to reporting currency / sum(gross_premium) converted; is_current rows only.
