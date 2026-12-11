# Session 05 (wave 2): Metric View YAML Synthesis

Run 181874387753600, mode edit + allow_execute, branch genie-build-marine_lr. Only read-only SQL was run. No registration and no Git.

## Inputs and skills
* The ontology-mv-synthesis skill could not be loaded by its UC id, so I used the SDK checkout fallback `skills/ontology-mv-synthesis/SKILL.md` and `references/yaml-patterns.md`.
* Read: PROJECT_MEMORY.md, sdk_config.json, docs/inputs_report.md, plans INDEX + plan 05, research 02 (KPIs) and 05 (subdomains), data_profiles/data_model_summary.md, and the wave 0-1 session summaries.
* docs/context has only a source inventory (no supplemental formulas, per session 03). No hi_genie folder.
* Installed SDK wheel 0.1.2 from the sdk_wheels volume into the session.

## Problem: sources span three schemas
The source tables are in `published`, `raw` and `transform` of the source catalog, and `source_schema_for_reads` is not set. Sessions 01 and 04 flagged this. One `${source_schema}` token cannot cover all three.
* Decision: keep `${source_catalog}` tokenized and write the schema as a literal (`${source_catalog}.published.<t>`, `.raw.<t>`, `.transform.<t>`). The validator reports this as an MV004 **warning**, not an error. There are 11 such warnings, and no literal catalogs.
* Conflict: plan 05's acceptance criteria say "no literal schemas". The manifest scope and wave gate only forbid literal catalogs, and the manifest wins (guardrail 3).
* Effect: the bundle's `source_schema` variable is not used by these views.
* Owner request: confirm this approach. Alternatives are a single curated or staging schema of views (which needs per-catalog tokens for the real 3-catalog case), or an SDK change to support per-schema tokens.

## Metric views (domain folder marine_cargo_loss_ratio)
| view | subdomain | source (grain) | joins | dims | measures | materialized |
|---|---|---|---|---|---|---|
| mv_marine_cargo_loss_ratio_policy_results | loss_ratio | published.claims_stats_policy_summary (policy, USD) | 0 | 12 | 11 | yes |
| mv_marine_cargo_loss_ratio_claim_lines | loss_ratio | published.claims_stats_claim_lines (claim x kind x interest x currency, native) | 0 | 13 | 7 | no |
| mv_marine_cargo_loss_ratio_claims_financials | claims | published.loss_claims_financial_detail (claim x participation x currency, native), filter is_current | 4 (claim -> claim_policy -> pas_policy; claim -> client_party) | 11 | 8 | yes |
| mv_marine_cargo_loss_ratio_participations | claims | transform.int__eclipse_participations_rebuilt (participation, native) | 1 (claim) | 8 | 7 | no |
| mv_marine_cargo_loss_ratio_policy_premium | underwriting | raw.pas_policy (policy, native) | 0 | 10 | 4 | no |
| mv_marine_cargo_loss_ratio_data_quality | data_quality | published.test_results (assertion) | 0 | 5 | 4 | no |

Joins: every join has a `# verified:` line copied from a data_model_summary.md row. Each one is many_to_one or one_to_one with orphan_rate 0.0000, and has `rely.at_most_one_match`.
* Not joined: fx_rates (many_to_many on currency_code), client_party on GlobalClientId (many_to_many), and raw/stg eclipse_loss (signed movements, 0.018 orphan rate). The rebuilt participations table is used instead.
* Currency: native-currency measures say in their comments to group by Currency Code. USD totals come only from the policy summary, which is already converted at fx_rate_type ECLIPSE on 2026-12-10.

## KPI -> metric view mapping
| KPI (research 02) | view | measure |
|---|---|---|
| Loss Ratio | policy_results | Loss Ratio (ratio of sums, fraction 0-1) |
| Gross Incurred Loss | claims_financials | Gross Incurred Amount |
| Net Incurred Loss | claims_financials | Net Incurred Amount |
| Net Loss Ratio | not built | no USD net incurred at policy grain. Recoveries are 0, so it equals Loss Ratio |
| Paid Loss Ratio | policy_results | Paid Loss Ratio |
| Outstanding Claims | claims_financials | Outstanding Amount (also Outstanding Loss USD in policy_results) |
| Earned Premium | not computable | proxied by Gross Written Premium USD (comment says so) |
| Written (Gross) Premium | policy_premium | Gross Written Premium (native); USD in policy_results |
| Adjustment Premium | not computable | no deposit/adjustment data |
| Claim Frequency | policy_results | Claim Frequency (claims per policy) |
| Claim Severity | policy_results | Claim Severity USD |
| General Average Loss Ratio | claim_lines (numerator only) | General Average Incurred Amount, Is General Average (native currency, no premium join) |

Some KPIs show up in more than one view (Claim Count, Policy Count). In each view they aggregate that view's own grain.

Sanity check (read-only SQL): on the policy summary, sum(incurred_usd)/sum(gross_premium_usd) = 0.1855, and paid + outstanding - incurred = 0.

## Owner decisions
* General average rule: `interest = 'general average'` (claim lines: 1 line) or `ClaimDescription = 'General average contribution'` (raw eclipse: 14 rows). The first is used as a candidate. GA loss ratio needs a USD GA numerator at policy grain, which the sources do not provide.
* Premium basis: is gross_premium deposit or final adjusted? The views treat it as written premium, used as a proxy for earned.
* Claim amounts: 100% or the carrier line share (hereto_share_pct)? Unconfirmed, and stated in the comments.
* Data quality view: should agents expose it? It is included and kept in its own subdomain so curation can exclude it.
* Literal schemas (see above).

## Materialization ranking
No table has 10M or more rows, and all tables are tiny.
| view | joins | rows | score | threshold met | materialized |
|---|---|---|---|---|---|
| claims_financials | 4 | 447 | 1788 | >= 3 joins | yes |
| participations | 1 | 447 | 447 | none | no |
| policy_results | 0 | 219 | 0 | headline KPI (Loss Ratio) | yes |
| claim_lines | 0 | 449 | 0 | none | no |
| policy_premium | 0 | 219 | 0 | none | no |
| data_quality | 0 | 2007 | 0 | none | no |

That is 2 blocks, under the cap of 3. Both use mode relaxed, every 6 hours, refresh_policy auto, cluster_by auto, and categorical dimensions only (Underwriting Year, Client Name; Currency Code, Claim Status, Underwriting Year).

## Checks
* `python -m genie_ontology_modeled_knowledge_sdk.mv_yaml validate ontology-metric-views/metric_views`: exit 0, 6 files checked, 0 errors, 11 warnings (all MV004 literal schema).
* `mv_yaml.render_ddl` with dev parameters: no `${` left in any DDL.
* Column reference check: every `alias.column` in dimension, measure, filter and join `on` expressions exists in information_schema for the aliased table. Every materialization dimension is a defined dimension. 0 problems.
* `manifest.build_manifest` + `validate_manifest_json`: no errors. `write_manifest` wrote 6 entries sorted by name.
* Platform dry run (scratch registration): skipped, because there is no sql.ddl authorization. Registration in session 06 is the first platform check. Nested join paths, FILTER references and materialization are not verified until then.
* EXPLAIN: skipped. Per the skill, it is not a dry run for metric views.

## Files
* ontology-metric-views/metric_views/marine_cargo_loss_ratio/*.yml (6 files)
* ontology-metric-views/metric_views/manifest.json

## Notes for later sessions
* 06: if registration fails on a nested path (`claim.claim_policy.pas_policy.*`) or a materialization block, the fix goes in these YAMLs (owned by 05 and the tuning sessions).
* 08: there are 6 views and 4 subdomains, so one agent is enough. Consider excluding data_quality.
