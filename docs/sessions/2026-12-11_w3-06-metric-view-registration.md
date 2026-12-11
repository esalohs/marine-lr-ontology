# Session 06 (wave 3): Metric View Registration & Smoke Tests

Build run 664960458259955 (repair of build run 181874387753600), status **pass**.

## Repair run 664960458259955 (2026-12-11)
* Branch check: Git folder on `genie-build-marine_lr` at fda1202 (repos API).
* Confirmed the owner fix: `register_single_mv` no longer calls `dbutils.jobs.taskValues.set`; it ends with `dbutils.notebook.exit(json.dumps(summary))`.
* `bundle validate --strict --target dev`: Validation OK. `bundle deploy --target dev`: 0 created, 0 changed, 3 unchanged (source-linked, so the fixed notebook is what runs).
* `bundle run register_metric_views --target dev --no-wait`, polled via `jobs.get_run`: run 1113141791466777 **SUCCESS** (16:27:14Z-16:31:10Z, after the build run started at epoch ms 1797006229889).
* Tasks: generate_manifest SUCCESS (6 views, 11 MV004 warnings), register_each_mv SUCCESS (6/6 iterations), smoke_test SUCCESS (6/6 passed), cardinality_test SUCCESS (2 checked, 0 failed).
* Cross-check: all 6 `manifest.json` entries exist as `METRIC_VIEW` in `crb_we_marine_uat.dev_ethan_lee_transform`, `last_altered` within the run window. Job environment installs the SDK wheel 0.1.2 from `sdk_wheels/releases/0.1.2/`; no vendored copy in the bundle.
* Rewrote `docs/registration/registration_results.md` for this run; refreshed `resolved_at` in `docs/registration/resolved_target.json` (values unchanged, re-confirmed from `bundle summary`: catalog crb_we_marine_uat, schema dev_ethan_lee_transform, warehouse 5515d771ccfdc65c).
* Open follow-up (owner, not blocking): apply the same `taskValues.set` removal to the SDK run kit template `templates/run` so new scaffolds get the fix.

| Check (repair run) | Result |
|---|---|
| bundle validate --strict (dev) | pass |
| bundle deploy (dev) | pass |
| registration_job | pass: run 1113141791466777 SUCCESS |
| mv_smoke | pass: 6/6 registered, smoke + cardinality SUCCESS, installed wheel 0.1.2 |
| resolved_target | pass |

## First attempt: build run 181874387753600 (blocked)

## What was done
* Branch check: Git folder on `genie-build-marine_lr` at e6069c1 (repos API).
* Prereqs: `variable-overrides.json` present (not read or printed); SDK wheel 0.1.2 present under `sdk_wheels/releases/0.1.2/` (HEAD 200).
* `bundle validate --strict --target dev`: Validation OK.
* `bundle deploy --target dev`: created schema `ontology_schema` (+ grants) and job `register_metric_views` (id 564324695717421). Source-linked deployment (`workspace.file_path` = the Git folder bundle root).
* `bundle run register_metric_views --target dev`: run 618470839462925, **FAILED**.
* Wrote `docs/registration/registration_results.md` and `docs/registration/resolved_target.json` (from `bundle summary`: catalog crb_we_marine_uat, schema dev_ethan_lee_transform, warehouse 5515d771ccfdc65c).

## Problem and root cause
All 6 `register_single_mv` for-each iterations created their metric view (all 6 exist as METRIC_VIEW in the target schema, altered by this run), then failed on the notebook's last cell: `dbutils.jobs.taskValues.set(...)` raises `INVALID_PARAMETER_VALUE: ... is an iteration of a For each run; setting task values is not supported for iterations.` `smoke_test` and `cardinality_test` were skipped (UPSTREAM_FAILED).

This is a bug in the bundle template notebook `ontology-metric-views/notebooks/register_single_mv` (cell "Exit with summary and resolved target"), which comes from the SDK run kit templates. It is not a YAML defect, so wave 2 does not need to re-run. The notebook is outside this session's owned paths (`docs/registration/**`), so it was not edited.

## Requests
* Owner: remove the `dbutils.jobs.taskValues.set(key="summary", ...)` call from `register_single_mv` (the exit value already carries the summary), in the project and in the SDK template `templates/run` so new scaffolds get the fix. Then re-run wave 3 (deploy + `bundle run register_metric_views --target dev`).

## Checks
| Check | Result |
|---|---|
| bundle validate --strict (dev) | pass |
| bundle deploy (dev) | pass |
| registration_job (run SUCCESS after build start) | fail: run 618470839462925 FAILED |
| mv_smoke (all registered + smoke/cardinality SUCCESS, installed wheel) | fail: views created, tests skipped; installed wheel 0.1.2 confirmed |
| resolved_target | pass |

## Notes
* Session 05's open owner questions (literal schemas, premium basis) still stand; they did not block registration.
* No Git commands were run; no files outside `docs/registration/**` were changed (besides this summary and the status file).
