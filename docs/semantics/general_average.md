---
term: General Average
synonyms: [GA]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [General Average Loss Ratio, Salvage, Particular Average]
sources: ['https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=68', 'https://comitemaritime.org/work/york-antwerp-rules-yar/', 'https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2']
---
## Definition

Arises when ship and cargo face a common danger and part of the ship or cargo is intentionally sacrificed or extra expenditure incurred to avoid it ([IUMI Guide to Marine Cargo Insurance](https://iumi.com/wp-content/uploads/2025/01/Guide_to_Marine_Cargo_Insurance.pdf#page=68)). Adjusted under the York-Antwerp Rules, current version 2016 ([York-Antwerp Rules - CMI](https://comitemaritime.org/work/york-antwerp-rules-yar/)).

## Business context

GA adjustments take time after the voyage, with cargo security often given as an insurer's General Average Guarantee ([CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2)), so GA claims are tracked as their own population.

## Data usage

Source tables: published.loss_claims, raw.eclipse_loss

not yet mapped: GA claims identified by a coded column confirmed in EDA.

## Values from EDA

values_from_eda: true

Columns: published.loss_claims.cause_of_loss_code, raw.eclipse_loss.ClaimType. Code meanings are confirmed by the deep EDA profiles, not by web research.
