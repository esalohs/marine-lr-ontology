# Session 09 (wave 5): Genie Agent Deployment & Probe

Build run 664960458259955, mode edit + allow_execute + allow_deploy, branch `genie-build-marine_lr` (checked with repos.get: head 2d8993db1540). No Git commands. Fresh run (no earlier 09 status file).

## Context read
PROJECT_MEMORY.md, plans INDEX + plan 09, waves.json session 09, session 08 summary + status, ontology-genie-agents README / databricks.yml / resources/genie_agents.yml. `variable-overrides.json` exists for dev (not opened or printed).

## Work
1. Installed SDK wheel 0.1.2 from the sdk_wheels volume. Rendered in-process with `geniespace.main(["render", "agents", ".rendered", "--params", "../docs/registration/resolved_target.json", "--check"])` (session 08 reported the subprocess form fails on serverless auth): rc 0, "target schema and 6 identifiers resolve"; rendered file has no `${` tokens and `validate_space` returns no problems.
2. `bundle validate --strict --target dev` (ontology-genie-agents): Validation OK.
3. `bundle deploy --target dev`: Created genie_spaces.marine_cargo_loss_ratio_agent (1 created). Space id `01f1f584467310f091d375d1d1c38bdb` from `bundle summary`; GET /api/2.0/genie/spaces shows create/update time 2026-12-11T16:59:49Z, after the build run start (16:23:49Z).
4. Probe: first sample question of the deployed space, "Which 5 clients have the highest loss ratio?" -> COMPLETED, query attachment on `mv_marine_cargo_loss_ratio_policy_results`, query result SUCCEEDED, 4 rows (only 4 clients in the data).
5. Wrote `docs/deployment/deployment_results.md`.

## Checks
| Check | Result |
|---|---|
| geniespace render --check | pass (rc 0) |
| bundle validate --strict (ontology-genie-agents, dev) | pass |
| bundle deploy (ontology-genie-agents, dev) | pass (1 created) |
| agent_probe | pass (1/1 SUCCEEDED query attachment) |
| bundle validate --strict (ontology-metric-views, dev) | pass (read-only, for the wave validate_bundles list) |

## Notes
* The render step rewrites the gitignored build artifact `ontology-genie-agents/.rendered/marine_cargo_loss_ratio_agent.geniespace.json` (outside owned paths, but required by plan 09 task 1; not committed).
* Deployment is source-linked in dev mode: the space references the working-tree `.rendered/` file.
* For session 10: one agent, space id above; the probe answered with a query, so no text-only failures to carry forward.
* Dev agent permissions: none beyond the deploying developer (target default).
