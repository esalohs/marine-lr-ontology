# Cross-view benchmark notes (session 10c, wave 6)

Build run 664960458259955. File: `docs/tuning/benchmark/cross_view.yml` (44 questions, ids `x-001` to `x-044`, all `type:cross_view`, each tagged with two or more `view:` tags).

## How expected_sql was checked
* Tokens `${target_catalog}.${target_schema}` rendered from `docs/registration/resolved_target.json` (dev target), run read-only on warehouse `5515d771ccfdc65c` via the Statement Execution API on 2026-12-11.
* The run below was made from the committed file content (loaded with `benchmark.load_questions`), after the file was written; it matched the authored set exactly (44 ids, same questions, SQL and tags).
* Pattern: each metric view is aggregated with `MEASURE()` in its own CTE at a shared key (Policy Number, Broker Claim Number, Underwriting Year, Accident Year, Client Name, Insured Name, Currency Code, Claim Status, Risk Covered, Line Share Pct, Inception Month), then the CTE results are joined. No raw-table joins.
* `mv_marine_cargo_loss_ratio_data_quality` is not used: it has no business key shared with the other views (test-run audit grain).

## Statement states

| id | state | statement_id | rows |
|---|---|---|---|
| x-001 | SUCCEEDED | 01f1f587-9076-1f62-a417-0c96ac6f4ca2 | 6 |
| x-002 | SUCCEEDED | 01f1f587-9158-11b5-a5c9-8f4a187ffa33 | 16 |
| x-003 | SUCCEEDED | 01f1f587-9207-111a-8208-f8852e60323a | 1 |
| x-004 | SUCCEEDED | 01f1f587-9266-1912-b3d4-9465da9dc1a5 | 15 |
| x-005 | SUCCEEDED | 01f1f587-9323-196c-b5d5-e48a8fdbe927 | 10 |
| x-006 | SUCCEEDED | 01f1f587-9375-185a-afdd-05e89d72c1dc | 2 |
| x-007 | SUCCEEDED | 01f1f587-93ec-1129-99e7-8fb1513a296a | 3 |
| x-008 | SUCCEEDED | 01f1f587-94a0-1992-84b1-45c73f7b978b | 3 |
| x-009 | SUCCEEDED | 01f1f587-9555-12b7-8097-9ee80366022c | 15 |
| x-010 | SUCCEEDED | 01f1f587-95bb-1971-9220-03600489d4c4 | 4 |
| x-011 | SUCCEEDED | 01f1f587-962a-1c81-83fe-64086fb5ad16 | 1 |
| x-012 | SUCCEEDED | 01f1f587-968b-1862-ae51-bb7d6bed3038 | 1 |
| x-013 | SUCCEEDED | 01f1f587-9707-1036-bdd4-db8a366d8e14 | 6 |
| x-014 | SUCCEEDED | 01f1f587-9760-17e0-be15-25e4e2f2e593 | 6 |
| x-015 | SUCCEEDED | 01f1f587-97b6-1ba6-8c44-5416c8c401e5 | 6 |
| x-016 | SUCCEEDED | 01f1f587-9859-17c0-abe1-42322935f765 | 16 |
| x-017 | SUCCEEDED | 01f1f587-98c6-10c5-ac6e-5d320403ba9c | 11 |
| x-018 | SUCCEEDED | 01f1f587-9930-1011-8eea-c6f4e1bcf7b0 | 110 |
| x-019 | SUCCEEDED | 01f1f587-99ac-1093-9b5b-86b955173caa | 6 |
| x-020 | SUCCEEDED | 01f1f587-9a19-19ee-8817-8bb962adbdd1 | 2 |
| x-021 | SUCCEEDED | 01f1f587-9a83-1444-9615-8d8be18eaa73 | 6 |
| x-022 | SUCCEEDED | 01f1f587-9ae8-173f-a4be-b2d6ecb2ccd5 | 6 |
| x-023 | SUCCEEDED | 01f1f587-9b51-1eeb-b746-fcd7059f7faf | 1 |
| x-024 | SUCCEEDED | 01f1f587-9bb0-1039-8986-236ba4862a1d | 1 |
| x-025 | SUCCEEDED | 01f1f587-9c23-11b7-96c3-7ab06f9eb24b | 1 |
| x-026 | SUCCEEDED | 01f1f587-9c84-19bc-ae06-54463949f0b5 | 2 |
| x-027 | SUCCEEDED | 01f1f587-9cd6-11b6-bea4-6f90c3a81ce3 | 6 |
| x-028 | SUCCEEDED | 01f1f587-9d2a-125b-bb09-56d2336a24ef | 6 |
| x-029 | SUCCEEDED | 01f1f587-9d82-1eb3-a0a2-b74eb9c23b64 | 1 |
| x-030 | SUCCEEDED | 01f1f587-9de1-11ac-bef7-95406fe18f27 | 3 |
| x-031 | SUCCEEDED | 01f1f587-9eb0-1e8c-b1a5-005479c95955 | 1 |
| x-032 | SUCCEEDED | 01f1f587-9f1b-1819-91c3-4364b1bdec7e | 15 |
| x-033 | SUCCEEDED | 01f1f587-9fd0-131a-a02d-589c7b9583ea | 6 |
| x-034 | SUCCEEDED | 01f1f587-a087-13a3-a681-09b8c4d4b334 | 1 |
| x-035 | SUCCEEDED | 01f1f587-a0dd-1792-a466-80241a7ff80f | 1 |
| x-036 | SUCCEEDED | 01f1f587-a133-189a-9d26-93af7569b209 | 1 |
| x-037 | SUCCEEDED | 01f1f587-a1a3-13fb-9c16-5c273edda2d0 | 1 |
| x-038 | SUCCEEDED | 01f1f587-a1fe-1886-9e06-f44000057056 | 1 |
| x-039 | SUCCEEDED | 01f1f587-a262-1aee-8b77-78a9190f49db | 2 |
| x-040 | SUCCEEDED | 01f1f587-a2dd-1dee-8d78-1d616d080a0b | 2 |
| x-041 | SUCCEEDED | 01f1f587-a33f-1319-ab39-48b7031b6c90 | 10 |
| x-042 | SUCCEEDED | 01f1f587-a42a-128f-98f9-a39574c6d13d | 6 |
| x-043 | SUCCEEDED | 01f1f587-a535-1628-baf9-2d6ff597d6ca | 10 |
| x-044 | SUCCEEDED | 01f1f587-a5d1-1e8d-bf42-5d714493e217 | 44 |

## Coverage (`benchmark.coverage`, SDK 0.1.2)

This file alone (expected to fail the set-level rules; the gate checks the combined set):
* 44 questions, 44 cross-view. Per view: claim_lines 19, claims_financials 21, data_quality 0, participations 12, policy_premium 13, policy_results 29.
* Problems reported: total 44 < 100; data_quality has 0 questions and no measures/dimensions tagged; types other than `cross_view` unused. Every measure and dimension of the five business views is tagged at least once in this file.

Combined set snapshot (read-only, group_a.yml + group_b.yml + cross_view.yml as they stood at the end of this session; 10a/10b were running in parallel, so this may change):
* 142 questions, 44 cross-view (share 0.31 >= 0.25). Per view: claim_lines 35, claims_financials 38, data_quality 13, participations 28, policy_premium 29, policy_results 49. Type mix: breakdown 20, cross_view 44, edge 11, filter 20, ratio 11, simple 7, synonym 15, time 14. No problems reported.

## Caveats for tuning
* x-012 answers "0 litigated policies" (no claim is litigated in the data); kept as an edge question.
* x-028 threshold is 50% (no policy is above 100% loss ratio at policy level in this data).
* Native-currency amounts (claim lines, financials, participations) are never summed across currencies; questions group by Currency Code or filter to USD (x-033).
