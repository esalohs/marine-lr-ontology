# Session 02 (wave 1) — Domain Research & Glossary

Run: 181874387753600. Mode: edit + allow_execute. Status: pass.

## What was done
* Verified the Git folder is on `genie-build-marine_lr` (read-only `status`); no Git commands run otherwise.
* Loaded the runner skill and the `ontology-domain-research` skill from the SDK checkout fallback (the UC skill ids could not be loaded through the skill loader).
* Read table metadata only: one `information_schema.columns` query across the three source schemas (`published`, `raw`, `transform`) for the 15 configured tables, plus a per-table column list. No data scans.
* Web searches: 7 of the 10 allowed (terminology, subscription market, KPI formulas, benchmarks, regulation, open-cover premium, subrogation/GA adjustment).
* Wrote research docs 01-05 and 30 glossary term files (with `pages.write_terms`).

## Files created
* `docs/research/01_domain_overview.md`, `02_kpi_definitions.md`, `03_regulatory_context.md`, `04_industry_benchmarks.md`, `05_domain_subdomain_proposal.md`
* `docs/semantics/*.md` (30 terms): accident_year, adjustment_premium, broker_claim_reference, claim_frequency, claim_severity, claim_status, conveyance_limit, deposit_premium, earned_premium, general_average, general_average_loss_ratio, gross_written_premium, incurred_loss, institute_cargo_clauses, line_share, loss_ratio, net_incurred_loss, net_loss_ratio, open_cover, outstanding_claim, paid_loss, paid_loss_ratio, particular_average, recovery, reporting_currency_conversion, salvage, subrogation, subscription_market, sue_and_labour, underwriting_year

## Decisions
* Subdomains: `loss_ratio`, `claims`, `underwriting`, `data_quality`. `raw.fx_rates` and `raw.client_party` are shared dimensions with `claims` as their home subdomain. Every source table is assigned to exactly one subdomain or listed as shared.
* Premium-based KPIs are proxies: the tables carry gross (written) premium only, with no earned or deposit/adjusted split. Adjustment premium is marked `not computable`.
* General average, particular average, claim status, sue and labour, line share participation type and FX rate type have `## Values from EDA` sections; no code meanings were guessed.
* Table names are written as `schema.table` without the catalog, to keep workspace-specific identifiers out of the files.
* File names follow the skill contract (`01_domain_overview.md`, `04_industry_benchmarks.md`) instead of the plan's `01_terminology.md` / `04_benchmarks.md`. The manifest scope says "docs/research/01-05" and the wave gate checks 01-04 plus `05_domain_subdomain_proposal.md`.

## Checks (scripted, on the written files)
* Docs 01-05 exist, each `## Sources` has https links (01: 12, 02: 13, 03: 12, 04: 7, 05: 3): pass
* 02 KPI table has `formula` and `proxy` columns (12 KPIs): pass
* 04 uses `not found` where no source exists: pass
* 05 assigns all 15 tables, snake_case subdomains: pass
* 30 term files meet the front matter, section and `Source tables:` contract, and their subdomains are in 05: pass
* `pages.parse_glossary('docs/semantics')` parsed 30 of 30: pass
* Every proxy KPI term has a `Proxy:` line: pass
* No workspace identifiers (catalog, host, user, warehouse, domain id) in the files: pass

## Notes / open questions for later sessions
* Session 04 (EDA): report coded values for `loss_claims.cause_of_loss_code`, `eclipse_loss.ClaimType`, `claim_status_code`, `claims_stats_claim_lines.kind`, `eclipse_loss.ParticipationType`, `fx_rates.rate_type`, so the GA population can be identified.
* Session 05: compute the loss ratio as a ratio of sums, never an average of `claims_stats_policy_summary.loss_ratio`. Convert amounts to one currency before summing. Use `is_current` rows in `loss_claims_financial_detail`.
* Owner: say whether `pas_policy.gross_premium` is deposit or final adjusted premium, and whether claim amounts are 100% or carrier share.
* The SDK was pip-installed from the SDK checkout source (version 0.1.2), not from the wheel volume.

## Requests
None.
