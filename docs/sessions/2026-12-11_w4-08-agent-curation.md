# Session 08 (wave 4): Genie Agent Curation

Build run 664960458259955, mode edit + allow_execute, branch `genie-build-marine_lr` (checked via `.git/HEAD`). No deploys, no Genie API writes, no Git commands.

## Inputs and skill
* The ontology-agent-curation skill could not be loaded by its UC id (`crb_we_genie_build_waves_uat.dev_ethan_lee_ontology_sdk`), so I used the SDK checkout fallback `skills/ontology-agent-curation/SKILL.md`.
* Read: PROJECT_MEMORY.md, sdk_config.json (`max_metric_views_per_agent` 30), plans INDEX + plan 08, `metric_views/manifest.json`, `docs/registration/registration_results.md` (6/6 registered), `resolved_target.json`, all 6 metric view YAMLs, research 02 (KPIs) and 05 (subdomains), `docs/context/00_source_inventory.md` (no supplemental inputs), `data_model_summary.md`, session 05 and 06 summaries.
* Installed SDK wheel 0.1.2 from the `sdk_wheels` volume into the session.

## Agent plan
`geniespace.plan_agents(mvs, max_per_agent=30)` (effective limit 30): 6 registered views <= 30, so **one agent**, `marine_cargo_loss_ratio_agent`, with all 6 views (tokenized `${target_catalog}.${target_schema}.<view>`). No `config_warnings` apply (30 is not above the limit).
* Data quality view: included, because the plan was not overridden by hand (skill rule). It is routed by an instruction so it is used only for test/reconciliation questions. Owner decision still open (research 05): whether to expose it at all. Removing it means changing the manifest/subdomain, not this file.

## Agent content
* **Sample questions (10)**, each from a research 02 KPI: overall loss ratio; loss ratio by underwriting year; top 5 clients by loss ratio; loss ratio change vs prior underwriting year; paid loss ratio by underwriting year; GWP USD by underwriting year; claim frequency and severity by underwriting year; outstanding reserves by currency for open claims; general average incurred by currency; open claims by accident year.
* **Text instructions (2)**, each for something no single metric view can express:
  1. Use `mv_marine_cargo_loss_ratio_policy_results` for loss ratios, premium and USD totals; the other views hold native-currency amounts. Reason: cross-view routing (which view to use) is not encodable in one view's YAML; it prevents summing across currencies.
  2. Use `mv_marine_cargo_loss_ratio_data_quality` only for test/reconciliation questions. Reason: routing for the operational view (pending owner decision).
* **Example SQL (2)**, multi-step only, `MEASURE()` syntax: top 5 clients by loss ratio (ranking), and loss ratio change vs prior underwriting year (`LAG` period-over-period). Both were rendered with `resolved_target.json` and run read-only: 4 and 6 rows returned.
* **Join specs: none.** The views sit at different grains (policy, claim line, claim x participation x currency, participation). The cross-grain relationships in `data_model_summary.md` are source-table joins already inside the view YAMLs; joining metric views would mix native-currency and USD grains. The headline ratio already combines numerator and denominator in `policy_results`.

## Files
* `ontology-genie-agents/agents/marine_cargo_loss_ratio_agent.geniespace.json` (written with the workspace import API, `format: RAW`; read-back sha256 matches the `space_to_json` text).
* `ontology-genie-agents/resources/genie_agents.yml`: replaced the template `ontology_agent` entry with `marine_cargo_loss_ratio_agent` (same warehouse, parent path and permissions; `file_path: ../.rendered/marine_cargo_loss_ratio_agent.geniespace.json`). No old placeholder agent file existed (only `.gitkeep`).
* `docs/domain_manifest.yml` from `geniespace.write_domain_manifest` with descriptions from research 05: domain `marine_cargo_loss_ratio`, subdomains claims, data_quality, loss_ratio, underwriting, all pointing at `marine_cargo_loss_ratio_agent`. **This is a proposal**: creating UC domains/subdomains is opt-in for the owner.
* Build artifact (gitignored, not committed): `ontology-genie-agents/.rendered/marine_cargo_loss_ratio_agent.geniespace.json`.

## Checks
| Check | Result |
|---|---|
| `validate_space` (committed file) | pass: no problems, 6 data sources (<= 30) |
| every referenced view registered (registration_results.md) | pass: 6/6 |
| no literal catalog, schema or warehouse id in committed file | pass |
| `geniespace render agents .rendered --params ../docs/registration/resolved_target.json --check` | pass: rc 0, "target schema and 6 identifiers resolve"; rendered file has no `${` tokens and passes `validate_space` |
| example SQL runs (rendered, read-only) | pass: 4 and 6 rows |
| `bundle validate --strict --target dev` (ontology-genie-agents) | pass: Validation OK |

## Notes and requests
* SDK friction: running `python -m genie_ontology_modeled_knowledge_sdk.geniespace render ... --check` as a subprocess from a serverless notebook failed with `default auth: runtime: 'NoneType' object has no attribute 'parent_header'`; calling `geniespace.main([...])` in-process worked. Worth handling in the SDK/CLI docs (owner, normal).
* Session 09: render first (the `.rendered/` copy exists now but is regenerated per target), then deploy `ontology-genie-agents` to dev; probe with the first sample question.
* Tuning sessions: if the data quality view is dropped by the owner, update manifest/subdomain and remove instruction 2.
