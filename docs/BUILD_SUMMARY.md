# Build summary: marine_cargo_loss_ratio (marine_lr)

One page: what the build created, what it assumed, what was signed off, how the agent scored, and what is still open. Every figure below comes from the linked file in this repo.

> Data note: the sources (`crb_we_di_uat`) hold dummy data. The numbers show how the build behaves, not business results.

| | |
|---|---|
| Build | Job [912766563655272](https://adb-7405610132179364.4.azuredatabricks.net/jobs/912766563655272/runs/664960458259955), run 664960458259955, result **SUCCESS** (waves 3-14; waves 0-2 in run 181874387753600) |
| Branch | [`genie-build-marine_lr`](https://github.com/esalohs/marine-lr-ontology/tree/genie-build-marine_lr), last wave commit `cb9f5b2` (one commit per wave: see `git log`) |
| Sources | 15 tables in `crb_we_di_uat` (`published`, `raw`, `transform`); [data model](data_profiles/data_model_summary.md) |
| Target (dev) | `crb_we_marine_uat.dev_ethan_lee_transform` (configured `transform`, dev-mode prefix); warehouse `5515d771ccfdc65c` |
| Sessions | 20 (01-18, with 10a-10c), all `pass` in their final run; session 06 was `blocked` in run 181874387753600 (template bug), then passed; [session index](sessions/INDEX.md) |

## 1. What was created

| Asset | Where | Details |
|---|---|---|
| Metric views (6) | [`mv_marine_cargo_loss_ratio_claim_lines`](https://adb-7405610132179364.4.azuredatabricks.net/explore/data/crb_we_marine_uat/dev_ethan_lee_transform/mv_marine_cargo_loss_ratio_claim_lines), [`..._claims_financials`](https://adb-7405610132179364.4.azuredatabricks.net/explore/data/crb_we_marine_uat/dev_ethan_lee_transform/mv_marine_cargo_loss_ratio_claims_financials), [`..._data_quality`](https://adb-7405610132179364.4.azuredatabricks.net/explore/data/crb_we_marine_uat/dev_ethan_lee_transform/mv_marine_cargo_loss_ratio_data_quality), [`..._participations`](https://adb-7405610132179364.4.azuredatabricks.net/explore/data/crb_we_marine_uat/dev_ethan_lee_transform/mv_marine_cargo_loss_ratio_participations), [`..._policy_premium`](https://adb-7405610132179364.4.azuredatabricks.net/explore/data/crb_we_marine_uat/dev_ethan_lee_transform/mv_marine_cargo_loss_ratio_policy_premium), [`..._policy_results`](https://adb-7405610132179364.4.azuredatabricks.net/explore/data/crb_we_marine_uat/dev_ethan_lee_transform/mv_marine_cargo_loss_ratio_policy_results) | 6/6 registered; smoke test 6 passed, cardinality test 2 checked (views with joins), 0 failed; [registration results](registration/registration_results.md). The schema also holds 2 metric view materializations and their pipeline tables. |
| Metric views bundle | [`ontology-metric-views/`](../ontology-metric-views/) | YAML definitions + job [`[dev ethan_lee] register_metric_views`](https://adb-7405610132179364.4.azuredatabricks.net/jobs/564324695717421) |
| Genie Agent | [[dev ethan_lee] Marine Cargo Loss Ratio Agent](https://adb-7405610132179364.4.azuredatabricks.net/genie/rooms/01f1f584467310f091d375d1d1c38bdb) (space `01f1f584467310f091d375d1d1c38bdb`) | Bundle [`ontology-genie-agents/`](../ontology-genie-agents/); probe question answered; [deployment results](deployment/deployment_results.md) |
| UC Pages (30, DRAFT) | Discover domain `crb_marine_loss_ratio` (`domains/149e004d-c6b2-4843-908f-f2dd4de14f31`) | Page ids per term in [pages results](pages/pages_results.md); glossary sources in [`semantics/`](semantics/) |
| Research | [`research/`](research/) | Domain overview, KPI definitions, regulation, benchmarks, subdomain proposal (cited) |
| Benchmark | [`tuning/benchmark/`](tuning/benchmark/) | 142 questions with SQL ground truth: 110 tuning, 32 holdout ([splits](tuning/splits.json)) |

## 2. Assumptions and decisions the build made

* Four subdomains: `loss_ratio`, `claims`, `underwriting`, `data_quality`; `raw.fx_rates` and `raw.client_party` are shared dimensions homed in `claims` ([proposal](research/05_domain_subdomain_proposal.md)).
* Joins and grains as profiled on full tables (no sampling); one notable orphan rate: `raw.eclipse_loss` to `published.loss_claims` on broker claim number, 1.8% unmatched ([data model](data_profiles/data_model_summary.md)).
* Native currency by default; USD only where asked ("premium written" / "gross premium" without USD = native premium with `Currency Code`): the one agent text instruction added in tuning ([tuning summary](tuning/tuning_summary.md)).
* One example SQL in the agent for a cross-view question (policy results by underwriting year joined to claim lines by year and currency).

## 3. Sign-offs

| Gate | Status |
|---|---|
| Automated wave gates 0-14 | All passed (wave 3 after the template fix `fda1202`) |
| Owner decisions in the research proposal | **Open** (see section 5) |
| Benchmark defects / ambiguous terms | **Open**: owner review |
| Human design and data sign-off | Not part of this run kit (proposed data engineering waves) |
| Pull request review and merge | **Open** |

## 4. Results

| Measure | Baseline | Final (iteration 4) |
|---|---|---|
| Tuning questions | 68.2% (75/110) | 78.2% (86/110) |
| Holdout questions | 75.0% (24/32) | 81.2% (26/32) |
| Independent report simulation | | 32/32 (4 personas x 8 turns) |

Tuning stopped at the asymptote rule after iteration 4 (iterations 5-6 made no changes); 29 plan actions applied, 0 reverted, 2 at the agent layer. Sources: [tuning summary](tuning/tuning_summary.md), [accuracy history](tuning/accuracy_history.json), [report simulation](evaluation/report_simulation_results.md).

## 5. Outstanding

Owner decisions ([research proposal](research/05_domain_subdomain_proposal.md)):

* [ ] Confirm whether `raw.pas_policy.gross_premium` is deposit or final adjusted premium.
* [ ] Confirm whether the data_quality tables should be exposed to the Genie Agent.
* [ ] Create the domain and subdomains in UC (opt-in).

Tuning follow-ups ([tuning summary](tuning/tuning_summary.md), 24 tuning-split failures):

* [ ] 19 benchmark defects: fix expectations in a new benchmark version (resets the accuracy curve).
* [ ] 4 ambiguous: confirm "broker office" = `Client Name` (x-010, x-041, x-043); reclassify a-031.
* [ ] 1 join issue (x-019): comment on claim lines `Currency Code` (join on broker claim number and currency).

Release:

* [ ] Review the 30 DRAFT pages and publish.
* [ ] Review and merge the `genie-build-marine_lr` pull request.
* [ ] Promotion: add `run_as` and production variables to the bundle `prd` targets.
