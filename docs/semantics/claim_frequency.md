---
term: Claim Frequency
synonyms: [frequency, claims per policy]
domain: marine_cargo_loss_ratio
subdomain: loss_ratio
related_terms: [Claim Severity, Broker Claim Reference]
sources: ['https://content.naic.org/glossary-insurance-terms?id=37']
---
## Definition

The incidence of claims on a policy during a premium period ([NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37)).

## Business context

Decomposes the loss ratio into how often and how large.

## Data usage

Source tables: published.claims_stats_policy_summary, published.claim_policy

Proxy: claims per policy, not per exposure unit (declared value).

sum(claims_count) / count(policies); nil-claim policies count zero.
