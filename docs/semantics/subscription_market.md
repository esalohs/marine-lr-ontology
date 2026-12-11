---
term: Subscription Market
synonyms: [subscription placement, horizontal subscription]
domain: marine_cargo_loss_ratio
subdomain: underwriting
related_terms: [Line Share, Broker Claim Reference]
sources: ['https://www.lloyds.com/about-lloyds/our-market/claims/claims-q-and-a-brokers']
---
## Definition

A placement where several insurers each subscribe part of one risk; all are notified of claims at the same time as the lead ([Claims Q and A - Brokers - Lloyd's](https://www.lloyds.com/about-lloyds/our-market/claims/claims-q-and-a-brokers)).

## Business context

A single limit is subscribed horizontally rather than in a tower, so no allocation up layers is needed.

## Data usage

Source tables: transform.int__eclipse_participations_rebuilt, published.loss_claims_financial_detail

one participation row per carrier share and currency (part_id, claim_party_role_relationship_id).

## Values from EDA

values_from_eda: true

Columns: raw.eclipse_loss.ParticipationType. Code meanings are confirmed by the deep EDA profiles, not by web research.
