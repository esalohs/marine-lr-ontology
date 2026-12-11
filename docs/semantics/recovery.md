---
term: Recovery
synonyms: [recoveries, salvage and subrogation recoveries]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Subrogation, Salvage, Net Incurred Loss]
sources: ['https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm', 'https://www.legislation.gov.uk/ukpga/Edw7/6/41/section/79/1991-02-01?view=plain']
---
## Definition

Amounts recovered after a loss, mainly salvage and subrogation; net loss measures deduct them ([Exhibit 99 - SEC filing](https://www.sec.gov/Archives/edgar/data/80661/000095015203006478/l01608aexv99.htm)).

## Business context

Separates gross from net loss reporting.

## Data usage

Source tables: published.loss_claims_financial_detail, raw.eclipse_loss

recovered_total (claim, medical, expense components) or RecoverySalvage + RecoverySubrogation + RecoveryIndemnity; RecoveryEstimated is an estimate, not a realised recovery.
