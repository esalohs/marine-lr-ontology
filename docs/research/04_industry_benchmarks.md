# 04 Industry Benchmarks — marine_cargo_loss_ratio

## Summary
IUMI is the main public source for marine cargo loss ratio benchmarks. It publishes underwriting-year cargo loss ratios defined as paid plus outstanding over gross premium, which matches this domain's gross-of-recoveries, gross-premium proxy. European cargo ultimate loss ratios fell from above 65% pre-Covid to just below 45% over the past six years, while 2024 underwriting-year figures were worse in Europe and the US. No public benchmark was found for general average frequency or adjustment duration, or for net-of-recoveries cargo loss ratios. The source data is synthetic, so these values are context, not targets.

## Findings

### Benchmark table
| kpi | value_or_range | tier | as_of | source |
|---|---|---|---|---|
| Cargo loss ratio (Europe, underwriting year, paid + outstanding / gross premium) | 2018 56%, 2019 65%, 2020 48%, 2021 54%, 2022 53%, 2023 46%, 2024 69% (approximate chart values) | market | IUMI 2025 report | [Global Marine Insurance Report 2024 — IUMI](https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22) |
| Cargo loss ratio (US, total) | 2015 67%, 2016 50%, 2017 54%, 2018 62%, 2019 68%, 2020 51%, 2021 56%, 2022 55%, 2023 49%, 2024 73% | market | IUMI Stats 2025 | [IUMI Stats 2025](https://iumi.com/wp-content/uploads/2026/02/IUMI-Stats-Report-2025-2.pdf#page=20) |
| Cargo ultimate loss ratio (Europe) | above 65% pre-Covid -> just below 45% over the past six years | market trend | IUMI Stats 2025 | [IUMI Stats 2025 — 17](https://iumi.com/wp-content/uploads/2025/11/IUMI-Stats-Report-2025.pdf#page=19) |
| Cargo loss ratio (Asia, paid basis) | about 45% rising to about 55%, still developing | market trend | IUMI Stats 2025 | [IUMI Stats 2025 — 17](https://iumi.com/wp-content/uploads/2025/11/IUMI-Stats-Report-2025.pdf#page=19) |
| Global cargo premium | USD 22.64 bn (2024, +1.6%) | market size | 2024 | [The IUMI Stats Report 2025 — IUMI](https://iumi.com/newsletter-december-2025/the-iumi-stats-report-2025/) |
| Global cargo premium | USD 24.2 bn (2025, +6.9%) | market size | 2025 | [IUMI Stats Report 2026 — IUMI](https://iumi.com/statistics/iumi-stats-report-2026/) |
| Cargo major claims average loss | USD 1.2 m (2024); 583 claim records in 2024 vs 719 in 2023 | major claims | 2024 | [IUMI Stats 2025 — 17](https://iumi.com/wp-content/uploads/2025/11/IUMI-Stats-Report-2025.pdf#page=19) |
| Net (of recoveries) cargo loss ratio | not found | — | — | not found |
| Paid loss ratio (cargo) | not found as a separate published series | — | — | not found |
| General average claim frequency | not found | — | — | not found |
| General average adjustment duration | not found (guidance says adjustment "usually takes some time" after the voyage; no statistic) | — | — | [CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2) |
| Deposit-to-adjusted premium ratio | not found | — | — | not found |

### Caveats
* IUMI notes data quirks: 2019 under-reporting, a 2021 reporting-method change for one large fronted cargo policy, and 2024 driven by a few companies with poor results ([Global Marine Insurance Report 2024 — IUMI](https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22)).
* Recent underwriting years reported on a paid basis are still developing ([IUMI Stats 2025 — 17](https://iumi.com/wp-content/uploads/2025/11/IUMI-Stats-Report-2025.pdf#page=19)).
* The latest IUMI report is the Global Marine Insurance Report 2026, covering data collected in 2025 ([Global Marine Insurance Report 2026 — IUMI](https://iumi.com/statistics/global-marine-insurance-report-2026-2/)); its cargo loss ratio values were not retrieved in this session.

## Relevance to the source tables
| Finding | Table / column | How it is used (measure, dimension, filter, page) |
|---|---|---|
| IUMI definition = paid + outstanding / gross premium | `published.claims_stats_policy_summary.incurred_usd`, `gross_premium_usd`, `loss_ratio` | comparable measure (gross basis) |
| Underwriting-year basis | `raw.pas_policy.inception`, `published.claim_policy.policy_effective_date` | year dimension |
| Development / maturity | `published.claims_stats_policy_summary.valuation_date`, `loss_claims_financial_detail.valued_as_of` | valuation dimension |

## Open questions
* Which benchmark region (Europe, US, global) the owner wants on pages and in agent instructions.
* Whether to show benchmarks at all, given the synthetic data.

## Sources
1. [Global Marine Insurance Report 2024 — IUMI](https://iumi.com/wp-content/uploads/2025/10/Global_Marine_Insurance_Report_2024.pdf#page=22) — IUMI
2. [IUMI Stats 2025](https://iumi.com/wp-content/uploads/2026/02/IUMI-Stats-Report-2025-2.pdf#page=20) — IUMI
3. [IUMI Stats 2025 — 17](https://iumi.com/wp-content/uploads/2025/11/IUMI-Stats-Report-2025.pdf#page=19) — IUMI
4. [The IUMI Stats Report 2025 — IUMI](https://iumi.com/newsletter-december-2025/the-iumi-stats-report-2025/) — IUMI, December 2025
5. [IUMI Stats Report 2026 — IUMI](https://iumi.com/statistics/iumi-stats-report-2026/) — IUMI
6. [Global Marine Insurance Report 2026 — IUMI](https://iumi.com/statistics/global-marine-insurance-report-2026-2/) — IUMI
7. [CMI Guidelines Relating to General Average](https://iumi.com/document/view/CMI_GA_Guidelines_and_Security_Forms__6422a6b569b3d.pdf#page=2) — CMI / IUMI
