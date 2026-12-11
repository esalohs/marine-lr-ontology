# Benchmark Group A Notes (session 10a)

Build run 664960458259955, 2026-12-11. File: `docs/tuning/benchmark/group_a.yml` (46 single-view questions, ids `a-001`..`a-046`).

## View group A
First half of `ontology-metric-views/metric_views/manifest.json` by name (6 views, so 3):
* `mv_marine_cargo_loss_ratio_claim_lines`: 16 questions (a-001..a-016)
* `mv_marine_cargo_loss_ratio_claims_financials`: 17 questions (a-017..a-033)
* `mv_marine_cargo_loss_ratio_data_quality`: 13 questions (a-034..a-046)

Type mix: breakdown 10, filter 10, time 7, synonym 5, ratio 5, edge 5, simple 4 (cross_view is 10c's file).

## expected_sql runs
Tokens rendered to `crb_we_marine_uat.dev_ethan_lee_transform` (from `docs/registration/resolved_target.json`), run read-only via the Statement Execution API on warehouse `5515d771ccfdc65c`. All 46 SUCCEEDED (re-run from the committed file after writing it).

| Question id | Statement state | Rows | Statement id |
|---|---|---|---|
| a-001 | SUCCEEDED | 1 | 01f1f587-222f-1295-ba6b-2cab3aebac30 |
| a-002 | SUCCEEDED | 2 | 01f1f587-22a1-1a31-a2a5-e9670b10c8b2 |
| a-003 | SUCCEEDED | 3 | 01f1f587-2300-1664-8896-f2d1bd30e996 |
| a-004 | SUCCEEDED | 7 | 01f1f587-234c-1b85-8e1f-52c486dad95f |
| a-005 | SUCCEEDED | 1 | 01f1f587-23e0-15b8-b864-e0d40492ffd2 |
| a-006 | SUCCEEDED | 5 | 01f1f587-2431-155c-b237-8110f5bd1027 |
| a-007 | SUCCEEDED | 2 | 01f1f587-2483-178d-853f-786d09a74af5 |
| a-008 | SUCCEEDED | 1 | 01f1f587-24d1-1694-8bcf-d0a6b2e15897 |
| a-009 | SUCCEEDED | 4 | 01f1f587-2521-13e5-bf31-f2f4e25d1609 |
| a-010 | SUCCEEDED | 2 | 01f1f587-2568-124f-adec-18078b5f27ae |
| a-011 | SUCCEEDED | 1 | 01f1f587-25d1-14a3-92a6-729baf58da59 |
| a-012 | SUCCEEDED | 5 | 01f1f587-2626-112d-b37f-d65809bdf90a |
| a-013 | SUCCEEDED | 7 | 01f1f587-2674-12aa-bcaa-568edd41bb22 |
| a-014 | SUCCEEDED | 1 | 01f1f587-26c8-1fd3-8a2e-c88272f53cd6 |
| a-015 | SUCCEEDED | 1 | 01f1f587-2716-1b2d-afa7-8d42e7d21cde |
| a-016 | SUCCEEDED | 2 | 01f1f587-2769-19f6-89c2-986fc27ce8b3 |
| a-017 | SUCCEEDED | 1 | 01f1f587-27b5-15ff-a8ef-f17040839d2e |
| a-018 | SUCCEEDED | 3 | 01f1f587-2812-16d1-8147-1b2b28f5b98e |
| a-019 | SUCCEEDED | 3 | 01f1f587-28ab-1712-a0dc-63707af3b245 |
| a-020 | SUCCEEDED | 15 | 01f1f587-2939-1773-9a51-62a5e606d567 |
| a-021 | SUCCEEDED | 3 | 01f1f587-29b3-1af6-92e4-71c7fb64cce5 |
| a-022 | SUCCEEDED | 3 | 01f1f587-2a33-16a8-94ed-49d4fa0c8fad |
| a-023 | SUCCEEDED | 1 | 01f1f587-2aad-12d1-ac36-0837da4c37f5 |
| a-024 | SUCCEEDED | 1 | 01f1f587-2b59-11e1-aa16-a707438eed2a |
| a-025 | SUCCEEDED | 5 | 01f1f587-2bc0-1392-8236-e9f63a67d826 |
| a-026 | SUCCEEDED | 10 | 01f1f587-2c1f-12a1-8ace-3b87ef3f5373 |
| a-027 | SUCCEEDED | 3 | 01f1f587-2c76-1bfa-950c-c9f0e6b09fb3 |
| a-028 | SUCCEEDED | 1 | 01f1f587-2cd6-1716-bc5f-1abce35e55ea |
| a-029 | SUCCEEDED | 1 | 01f1f587-2d34-12d7-928f-2f430703ffd3 |
| a-030 | SUCCEEDED | 1 | 01f1f587-2da6-1b37-bf06-09dc7abb92ca |
| a-031 | SUCCEEDED | 10 | 01f1f587-2e00-10fb-9e3f-fc8c957b3c60 |
| a-032 | SUCCEEDED | 1 | 01f1f587-2e5a-15b7-a8c9-4682487e870e |
| a-033 | SUCCEEDED | 1 | 01f1f587-2eb2-1fec-a152-6d8ef91cec78 |
| a-034 | SUCCEEDED | 1 | 01f1f587-2f0e-17f8-b27c-80900fef8960 |
| a-035 | SUCCEEDED | 1 | 01f1f587-2f59-1005-b915-9741dfcab45a |
| a-036 | SUCCEEDED | 4 | 01f1f587-2fae-1c3f-bea7-e23419343885 |
| a-037 | SUCCEEDED | 6 | 01f1f587-2ff7-193d-bee9-13daf95da198 |
| a-038 | SUCCEEDED | 1 | 01f1f587-303d-1a45-bf98-dfb988a55353 |
| a-039 | SUCCEEDED | 1 | 01f1f587-3096-1d43-b086-c2ceac70d800 |
| a-040 | SUCCEEDED | 0 | 01f1f587-30dc-1982-978b-b79876a98826 |
| a-041 | SUCCEEDED | 1 | 01f1f587-311a-1b50-8423-0e90eaa28eb2 |
| a-042 | SUCCEEDED | 1 | 01f1f587-316d-1245-b04f-623d5b7643e7 |
| a-043 | SUCCEEDED | 1 | 01f1f587-31b5-12a1-b90a-dd76640b3c87 |
| a-044 | SUCCEEDED | 4 | 01f1f587-31f9-12df-9bfb-77854158d122 |
| a-045 | SUCCEEDED | 1 | 01f1f587-323c-1313-bcd6-ea1b95c938f9 |
| a-046 | SUCCEEDED | 1 | 01f1f587-3287-1005-b243-d5a3c9d57ace |

a-040 legitimately returns 0 rows (no failed assertions in the data); a-046 returns one NULL row (no negative_control assertions in scenario S3).

## Coverage (own file only)
`benchmark.coverage(load_questions(group_a.yml), ontology-metric-views/metric_views)` with installed SDK wheel 0.1.2:
* Group A views: 16 / 17 / 13 questions (each >= MIN_PER_VIEW 12); every measure and dimension of the three group A views is tagged at least once; no problems reported for group A views.
* Expected file-local problems (covered by other sessions, the gate checks the combined set): 46 < 100 total, group B views (participations, policy_premium, policy_results) at 0, cross-view share 0%, type `cross_view` unused.

## Findings for tuning
* `mv_marine_cargo_loss_ratio_data_quality` `Pass Rate` (`MEASURE(Passed Assertion Count) / MEASURE(Assertion Count)`) raises `DIVIDE_BY_ZERO` under ANSI mode when a filter leaves no assertions. a-046 was first written with `MEASURE(Pass Rate)` and FAILED for that reason; it now uses `TRY_DIVIDE` over the two count measures. Suggested MV fix (owner / tuning, not this session): `TRY_DIVIDE` in the measure.
* Recoveries are 0 everywhere, so gross = net incurred (a-021, a-022, a-023 expect 0 / equal values).
* All claim financial rows share one valuation date (2026-12-10) and data quality has one test run, so time questions over those dimensions return one row.
