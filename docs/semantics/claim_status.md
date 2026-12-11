---
term: Claim Status
synonyms: [status, open/closed]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Broker Claim Reference]
sources: ['https://assets.lloyds.com/media/a58b290c-0451-4db5-94f4-20a08050cb14/LIMCLM_%28CLMLRC%29_Carrier_Claim_Notification_LIRMA_March_2023.pdf#page=61']
---
## Definition

The latest state of a claim (e.g. open or closed) carried in claims messages ([London Market Standard Claims Message](https://assets.lloyds.com/media/a58b290c-0451-4db5-94f4-20a08050cb14/LIMCLM_%28CLMLRC%29_Carrier_Claim_Notification_LIRMA_March_2023.pdf#page=61)).

## Business context

Separates open claims (reserves still moving) from closed claims.

## Data usage

Source tables: published.loss_claims, published.claims_stats_claim_lines, raw.eclipse_loss

filter or dimension on claim_status_code / claim_status.

## Values from EDA

values_from_eda: true

Columns: published.loss_claims.claim_status_code, published.claims_stats_claim_lines.claim_status, raw.eclipse_loss.ClaimStatus. Code meanings are confirmed by the deep EDA profiles, not by web research.
