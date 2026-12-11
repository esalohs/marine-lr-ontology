---
term: Subrogation
synonyms: [subrogation recovery]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Recovery, Salvage]
sources: ['https://www.legislation.gov.uk/ukpga/Edw7/6/41/section/79/1991-02-01?view=plain']
---
## Definition

On paying a loss the insurer is subrogated to all the rights and remedies of the assured against third parties ([Marine Insurance Act 1906, s.79](https://www.legislation.gov.uk/ukpga/Edw7/6/41/section/79/1991-02-01?view=plain)).

## Business context

Recoveries from carriers or other liable parties reduce net loss.

## Data usage

Source tables: raw.eclipse_loss, transform.stg__eclipse_loss

sum(RecoverySubrogation) per currency.
