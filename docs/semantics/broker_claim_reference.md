---
term: Broker Claim Reference
synonyms: [broker claim number, claim reference]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Claim Status, Claim Frequency]
sources: ['https://assets.lloyds.com/media/a58b290c-0451-4db5-94f4-20a08050cb14/LIMCLM_%28CLMLRC%29_Carrier_Claim_Notification_LIRMA_March_2023.pdf#page=61', 'https://www.lloyds.com/about-lloyds/our-market/claims/claims-q-and-a-brokers']
---
## Definition

The broker's identifier for a claim, sent with client, policy reference, loss date and location in London market claims messages ([London Market Standard Claims Message](https://assets.lloyds.com/media/a58b290c-0451-4db5-94f4-20a08050cb14/LIMCLM_%28CLMLRC%29_Carrier_Claim_Notification_LIRMA_March_2023.pdf#page=61)).

## Business context

All subscribing carriers are notified of the claim at the same time as the lead ([Claims Q and A - Brokers - Lloyd's](https://www.lloyds.com/about-lloyds/our-market/claims/claims-q-and-a-brokers)); the reference ties a claim across participations and currencies.

## Data usage

Source tables: published.loss_claims, published.claims_stats_claim_lines, raw.eclipse_loss

count(distinct broker_claim_number) per policy is the claim count; long-form references only (short-form duplicates excluded).
