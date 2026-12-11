---
term: Gross Written Premium
synonyms: [gross premium, written premium, GWP]
domain: marine_cargo_loss_ratio
subdomain: underwriting
related_terms: [Earned Premium, Deposit Premium, Loss Ratio]
sources: ['https://content.naic.org/es/node/11821']
---
## Definition

Premium generated from policies written during the period ([NAIC Glossary - premiums written](https://content.naic.org/es/node/11821)).

## Business context

The available loss ratio denominator in this dataset.

## Data usage

Source tables: raw.pas_policy, published.claims_stats_policy_summary

sum(gross_premium) in currency_code, or sum(gross_premium_usd).
