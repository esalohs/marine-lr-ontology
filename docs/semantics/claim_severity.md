---
term: Claim Severity
synonyms: [severity, average claim cost]
domain: marine_cargo_loss_ratio
subdomain: loss_ratio
related_terms: [Claim Frequency, Incurred Loss]
sources: ['https://www.sec.gov/Archives/edgar/data/80661/000095015205005462/l14442aexv99.htm']
---
## Definition

Average cost per claim, the companion of frequency in loss analysis ([Exhibit 99 - SEC filing 2005](https://www.sec.gov/Archives/edgar/data/80661/000095015205005462/l14442aexv99.htm)).

## Business context

Shows whether loss ratio moves come from larger claims.

## Data usage

Source tables: published.claims_stats_policy_summary

sum(incurred_usd) / sum(claims_count) where claims_count > 0.
