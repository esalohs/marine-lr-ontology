---
term: Particular Average
synonyms: [partial loss, PA]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [General Average]
sources: ['https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=69']
---
## Definition

A partial loss ([IUMI Guide to Marine Cargo Insurance](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=69)).

## Business context

Most cargo claims (damage, shortage) are particular average, as opposed to general average or total loss.

## Data usage

Source tables: published.loss_claims, raw.eclipse_loss

not yet mapped: identified by coded cause/claim type columns confirmed in EDA.

## Values from EDA

values_from_eda: true

Columns: published.loss_claims.cause_of_loss_code, raw.eclipse_loss.ClaimType. Code meanings are confirmed by the deep EDA profiles, not by web research.
