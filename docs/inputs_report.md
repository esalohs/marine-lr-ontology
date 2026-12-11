# Inputs Report — marine_lr (marine_cargo_loss_ratio)

Produced by session 01 (wave 0) with the installed SDK wheel `genie_ontology_modeled_knowledge_sdk` 0.1.2 (`config.load_config`, `validate_config`, `expand_tables`, `check_access`). Read-only on Unity Catalog.

## Config

| Field | Value |
|---|---|
| `domain_name` | `marine_cargo_loss_ratio` |
| `target_catalog` | `crb_we_marine_uat` (exists) |
| `target_schema` | `transform` (`crb_we_marine_uat.transform` exists) |
| `source_catalogs` | (none) |
| `source_schemas` | (none) |
| `source_tables` | 15 explicit tables (see below) |
| `source_catalog_for_reads` | `crb_we_di_uat` |
| `source_schema_for_reads` | (not set) |
| `supplemental_volume_dirs` | (none) |
| `dashboard_inputs` | (none) |
| `warehouse_id` | `5515d771ccfdc65c` |
| `max_metric_views_per_agent` | 30 |
| `sdk_distribution` | `wheel` |
| `skills` | catalog `crb_we_genie_build_waves_uat`, schema `dev_ethan_lee_ontology_sdk` |
| `pages_domain_id` | `domains/149e004d-c6b2-4843-908f-f2dd4de14f31` |
| `pages_status` | (not set; default) |
| `domain_context` | Marine cargo loss ratio = incurred loss / earned premium; claims grouped by conveyance (vessel/voyage, or location for storage); single horizontal limit across carriers (no layer allocation); key choices are gross vs net of recoveries and final adjusted vs deposit premium (open covers adjust at year end); general average claims tracked as a separate population. |

`validate_config`: 0 errors. `config_warnings`: none.

Note for later waves: the source tables span three schemas of `crb_we_di_uat` (`published`, `raw`, `transform`) and `source_schema_for_reads` is not set, so metric view YAML cannot rely on a single `${source_schema}` token for every table. This is not an access problem; session 05 should handle it (owner may set `source_schema_for_reads` or choose one schema of curated tables).

## Source tables

`expand_tables` returned 15 tables. Each was resolved with `tables.get` and read with `SELECT * ... LIMIT 0` (all ok).

* `crb_we_di_uat.published.claim_policy` — MATERIALIZED_VIEW, 8 columns
* `crb_we_di_uat.published.claims_stats_claim_lines` — MATERIALIZED_VIEW, 18 columns
* `crb_we_di_uat.published.claims_stats_policy_summary` — MATERIALIZED_VIEW, 15 columns
* `crb_we_di_uat.published.contract_check_results` — MANAGED, 6 columns
* `crb_we_di_uat.published.loss_claims` — MATERIALIZED_VIEW, 24 columns
* `crb_we_di_uat.published.loss_claims_financial_detail` — MATERIALIZED_VIEW, 28 columns
* `crb_we_di_uat.published.report_parse_results` — MANAGED, 5 columns
* `crb_we_di_uat.published.test_results` — MANAGED, 8 columns
* `crb_we_di_uat.raw.client_party` — MANAGED, 4 columns
* `crb_we_di_uat.raw.eclipse_loss` — MANAGED, 47 columns
* `crb_we_di_uat.raw.fx_rates` — MANAGED, 4 columns
* `crb_we_di_uat.raw.pas_policy` — MANAGED, 10 columns
* `crb_we_di_uat.transform.int__eclipse_claims_rebuilt` — MATERIALIZED_VIEW, 14 columns
* `crb_we_di_uat.transform.int__eclipse_participations_rebuilt` — MATERIALIZED_VIEW, 10 columns
* `crb_we_di_uat.transform.stg__eclipse_loss` — MATERIALIZED_VIEW, 52 columns

## Supplemental inputs

No supplemental inputs provided: `supplemental_volume_dirs` and `dashboard_inputs` are empty.

## Access problems

none

## Date

2026-12-11 (build run 181874387753600)
