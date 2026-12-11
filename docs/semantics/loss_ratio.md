---
term: Loss Ratio
synonyms: [incurred loss ratio, LR, gross loss ratio]
domain: marine_cargo_loss_ratio
subdomain: loss_ratio
related_terms: [Incurred Loss, Earned Premium, Gross Written Premium, Net Loss Ratio, Paid Loss Ratio]
sources: ['https://content.naic.org/glossary-insurance-terms?id=37', 'https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22']
---
## Definition

Incurred losses divided by earned premium ([NAIC Glossary](https://content.naic.org/glossary-insurance-terms?id=37)). IUMI publishes marine cargo loss ratios by underwriting year as paid plus outstanding over gross premium ([IUMI Global Marine Insurance Report 2024](https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22)).

## Business context

The headline profitability KPI for marine cargo. The answer depends on two choices: gross vs net of recoveries, and deposit vs final adjusted premium on open covers. Claims are grouped by conveyance (vessel/voyage, or storage location), not by event, because the limit attaches per conveyance.

## Data usage

Source tables: published.claims_stats_policy_summary, raw.pas_policy, raw.fx_rates

Proxy: gross (written) premium instead of earned premium; incurred is reported incurred (no IBNR).

sum(incurred_usd) / sum(gross_premium_usd) over policies; compute as a ratio of sums, never an average of the per-policy loss_ratio column; null when premium is zero.
