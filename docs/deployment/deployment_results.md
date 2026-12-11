# Genie Agent Deployment Results (wave 5, session 09)

* Build run: `664960458259955` (started 2026-12-11T16:23:49Z)
* Bundle: `ontology-genie-agents` (`marine_lr-ontology-genie-agents`), target `dev`, engine `direct`, commit `2d8993db1540`
* Render: `geniespace render agents .rendered --params ../docs/registration/resolved_target.json --check` -> rc 0, target schema and 6 identifiers resolve
* `bundle validate --strict --target dev`: Validation OK
* `bundle deploy --target dev`: 1 created, 0 changed, 0 deleted (2026-12-11T16:59:49Z, after the build run started)

## Agents

| Resource key | Space id | Title | Deploy time (UTC) | Probe question | Attachment type | Query state | Rows | Error |
|---|---|---|---|---|---|---|---|---|
| `marine_cargo_loss_ratio_agent` | `01f1f584467310f091d375d1d1c38bdb` | [dev ethan_lee] Marine Cargo Loss Ratio Agent | 2026-12-11T16:59:49Z (space `create_time` = `update_time`) | Which 5 clients have the highest loss ratio? | query (+ text) | SUCCEEDED | 4 | none |

## Probe details

* `marine_cargo_loss_ratio_agent`: first sample question of the deployed `serialized_space`. Message status COMPLETED (conversation `01f1f58454bf1f4d96860a01ade52f5a`). The query attachment queried `mv_marine_cargo_loss_ratio_policy_results` with the MEASUREs Loss Ratio, Gross Written Premium USD and Incurred Loss USD; `get_message_attachment_query_result` state SUCCEEDED with 4 rows. The text answer noted only 4 clients exist in the data (top: "Various", 73.6% loss ratio).

## agent_probe

pass: 1/1 agents answered their first sample question with a SUCCEEDED query attachment.
