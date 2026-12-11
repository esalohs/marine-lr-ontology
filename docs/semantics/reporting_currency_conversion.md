---
term: Reporting Currency Conversion
synonyms: [FX conversion, USD conversion, USD-converted, USD-denominated, in USD]
domain: marine_cargo_loss_ratio
subdomain: loss_ratio
related_terms: [Loss Ratio, Incurred Loss]
sources: ['https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18']
---
## Definition

Converting native-currency claim and premium amounts into one reporting currency; Lloyd's claims reporting keeps the original currency and converts where currencies differ ([Lloyd's Solvency II Risk and Claims Service User Guide](https://assets.lloyds.com/assets/pdf-reporting-and-disclosure-solvency-ii-risk-and-claims-service-user-guide-2019/1/pdf-reporting-and-disclosure-Solvency-II-Risk-and-Claims-Service-User-Guide-2019.pdf#page=18)).

## Business context

Amounts must not be summed across currencies without conversion.

USD-denominated vs USD-converted: on claim-financial, claim-line and policy-premium questions, "in USD" or "USD claims" means the rows whose native currency is USD (filter Currency Code = 'USD'; no conversion). A plain "gross premium" or "gross incurred" without "USD" is the native-currency amount, returned with its Currency Code. FX-converted USD totals across all currencies (amount converted at the valuation date) exist only at policy grain in the loss ratio results (incurred_usd, gross_premium_usd).

## Data usage

Source tables: raw.fx_rates, published.claims_stats_policy_summary

amount * rate_to_usd for the selected rate_type, latest effective_date on or before the valuation date.

## Values from EDA

values_from_eda: true

Columns: raw.fx_rates.rate_type. Code meanings are confirmed by the deep EDA profiles, not by web research.
