---
term: Salvage
synonyms: [salvage charges, salvage recovery]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Recovery, Subrogation, General Average]
sources: ['https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=69']
---
## Definition

Salvage charges are payable to a voluntary salvor who acts independently of contract to preserve insured property from an insured peril ([IUMI Guide to Marine Cargo Insurance](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=69)).

## Business context

Salvage appears both as a cost (charges) and as a recovery (value of saved goods) in claims data.

## Data usage

Source tables: raw.eclipse_loss, transform.stg__eclipse_loss

sum(RecoverySalvage) per currency for the recovery side.
