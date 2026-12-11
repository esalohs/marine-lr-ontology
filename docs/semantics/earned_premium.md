---
term: Earned Premium
synonyms: [EP]
domain: marine_cargo_loss_ratio
subdomain: underwriting
related_terms: [Gross Written Premium, Loss Ratio]
sources: ['https://content.naic.org/sites/default/files/pfr-24.pdf#page=18']
---
## Definition

The portion of premium attributable to coverage already provided ([NAIC PFR-24](https://content.naic.org/sites/default/files/pfr-24.pdf#page=18)).

## Business context

The standard loss ratio denominator.

## Data usage

Source tables: raw.pas_policy

Proxy: pro-rata of gross_premium over policy days (inception to inclusive expiration) up to the valuation date; no deposit/adjustment data.

gross_premium * least(1, days_elapsed / policy_days).
