---
term: General Average Loss Ratio
synonyms: [GA loss ratio]
domain: marine_cargo_loss_ratio
subdomain: loss_ratio
related_terms: [General Average, Loss Ratio]
sources: ['https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2', 'https://content.naic.org/glossary-insurance-terms?id=37']
---
## Definition

Loss ratio restricted to general average claims, tracked as its own population because GA adjustments take a long time after the voyage ([CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2)).

## Business context

Keeps slow-developing GA claims from distorting maturity reads of the main loss ratio.

## Data usage

Source tables: published.loss_claims, published.loss_claims_financial_detail, raw.eclipse_loss

Proxy: GA population identified from a coded column pending EDA confirmation; gross (written) premium denominator.

incurred on GA claims / gross premium.

## Values from EDA

values_from_eda: true

Columns: published.loss_claims.cause_of_loss_code, raw.eclipse_loss.ClaimType. Code meanings are confirmed by the deep EDA profiles, not by web research.
