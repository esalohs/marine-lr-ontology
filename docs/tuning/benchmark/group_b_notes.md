# Benchmark notes: View Group B (session 10b)

Run: build run 664960458259955, wave 6. Date checked: 2026-12-11.

## Views in group B

Second half of `ontology-metric-views/metric_views/manifest.json` by name (6 views, group B = last 3):

* `mv_marine_cargo_loss_ratio_participations`
* `mv_marine_cargo_loss_ratio_policy_premium`
* `mv_marine_cargo_loss_ratio_policy_results`

## Expected SQL execution

Each `expected_sql` was rendered with `docs/registration/resolved_target.json` (`${target_catalog}` / `${target_schema}` tokens replaced) and run read-only on the project warehouse with the Statement Execution API. Every statement reached state SUCCEEDED.

| Question id | Statement state | Rows | Statement id |
|---|---|---|---|
| b-001 | SUCCEEDED | 1 | 01f1f586-8116-1a02-9f79-3f2980c65122 |
| b-002 | SUCCEEDED | 3 | 01f1f586-86b3-1cfb-b339-33e6f800c059 |
| b-003 | SUCCEEDED | 3 | 01f1f586-8898-1dd8-9bf4-817d764dd7bf |
| b-004 | SUCCEEDED | 2 | 01f1f586-8936-1a93-a95e-5611704efb59 |
| b-005 | SUCCEEDED | 5 | 01f1f586-8bbd-1eed-8785-5e78b45535de |
| b-006 | SUCCEEDED | 5 | 01f1f586-8c98-196c-94b4-54b86aeeeb1e |
| b-007 | SUCCEEDED | 1 | 01f1f586-8d52-1147-ad93-2bee7914c3b1 |
| b-008 | SUCCEEDED | 4 | 01f1f586-8de3-17d5-8fdc-1cd7fcd23277 |
| b-009 | SUCCEEDED | 1 | 01f1f586-8e92-1770-9b4d-329ab5b559dc |
| b-010 | SUCCEEDED | 3 | 01f1f586-8f2d-1904-8c60-d6c4fb7501c3 |
| b-011 | SUCCEEDED | 1 | 01f1f586-8fc7-1216-904e-f31bf7c26a8b |
| b-012 | SUCCEEDED | 3 | 01f1f586-9053-13c0-ad29-3fd076d4f3a5 |
| b-013 | SUCCEEDED | 2 | 01f1f586-90de-171c-b8ee-24029571c826 |
| b-014 | SUCCEEDED | 0 | 01f1f586-919c-1a5a-b229-e0e112f46237 |
| b-015 | SUCCEEDED | 1 | 01f1f586-924d-13f3-b3ca-aeb312b0d6d6 |
| b-016 | SUCCEEDED | 3 | 01f1f586-92e1-1d65-9f37-3eeebb4faf91 |
| b-017 | SUCCEEDED | 1 | 01f1f586-939e-1b9c-98db-9d65b7e8fa54 |
| b-018 | SUCCEEDED | 1 | 01f1f586-9438-1588-be75-33b75fbf7b4a |
| b-019 | SUCCEEDED | 6 | 01f1f586-94b0-1925-bd84-a8aaaa32a275 |
| b-020 | SUCCEEDED | 1 | 01f1f586-9544-1390-889e-6ddf241f51ce |
| b-021 | SUCCEEDED | 4 | 01f1f586-95ac-1d49-86c1-af4e33248a6c |
| b-022 | SUCCEEDED | 10 | 01f1f586-9625-1477-a2e3-b4b0f17ceb27 |
| b-023 | SUCCEEDED | 6 | 01f1f586-96ac-181c-85d7-a3b65b92401c |
| b-024 | SUCCEEDED | 1 | 01f1f586-9724-122f-aeea-20440567ebfb |
| b-025 | SUCCEEDED | 1 | 01f1f586-9798-1128-82f9-49defcafdc9c |
| b-026 | SUCCEEDED | 1 | 01f1f586-9806-16b9-b681-728f6b665964 |
| b-027 | SUCCEEDED | 1 | 01f1f586-9879-1ab7-8e8c-5eb9af507652 |
| b-028 | SUCCEEDED | 1 | 01f1f586-98eb-1381-be26-b0c6a8382755 |
| b-029 | SUCCEEDED | 2 | 01f1f586-9970-1678-9983-b7dc2e7c3a51 |
| b-030 | SUCCEEDED | 0 | 01f1f586-99e2-1625-9a34-b5afd49deec1 |
| b-031 | SUCCEEDED | 6 | 01f1f586-9a4e-1a25-bf19-8c337a048b89 |
| b-032 | SUCCEEDED | 4 | 01f1f586-9ad6-17da-adfe-5aabd608123a |
| b-033 | SUCCEEDED | 1 | 01f1f586-9b4c-15df-b3f5-d2e1729f6aa2 |
| b-034 | SUCCEEDED | 6 | 01f1f586-9bc1-1ce1-bfe1-24ce4a887b5e |
| b-035 | SUCCEEDED | 6 | 01f1f586-9c2e-151c-be45-170f88dd9bdb |
| b-036 | SUCCEEDED | 4 | 01f1f586-9ca3-1d95-89ea-67620a78b4d5 |
| b-037 | SUCCEEDED | 6 | 01f1f586-9d30-1445-a7e2-dbc9c6d2bf4a |
| b-038 | SUCCEEDED | 4 | 01f1f586-9dac-1375-9991-b2742cb6ba4f |
| b-039 | SUCCEEDED | 6 | 01f1f586-9e2b-166e-8521-3db473a0ce11 |
| b-040 | SUCCEEDED | 4 | 01f1f586-9eb8-1825-8e9f-f4b8ca3bb557 |
| b-041 | SUCCEEDED | 6 | 01f1f586-9f34-1e2a-952b-306dd697a4d8 |
| b-042 | SUCCEEDED | 2 | 01f1f586-9fb1-17ac-b185-a83559b9b830 |
| b-043 | SUCCEEDED | 5 | 01f1f586-a026-18e8-a1e1-088de2d13c6b |
| b-044 | SUCCEEDED | 1 | 01f1f586-a09b-18ce-bfa1-c5bcb99894eb |
| b-045 | SUCCEEDED | 1 | 01f1f586-a13c-1d3d-b4f3-ea183d1b90d9 |
| b-046 | SUCCEEDED | 1 | 01f1f586-a1c9-12e2-b5ed-dbaf4cbafe77 |
| b-047 | SUCCEEDED | 1 | 01f1f586-a238-1ed0-b71e-b481c280fbef |
| b-048 | SUCCEEDED | 1 | 01f1f586-a2a4-1d09-92b9-8ca7c9e5d873 |
| b-049 | SUCCEEDED | 1 | 01f1f586-a31e-1cd0-9d36-9a37742b70cd |
| b-050 | SUCCEEDED | 1 | 01f1f586-a38c-137f-bbb2-ff6d59ab1b19 |
| b-051 | SUCCEEDED | 5 | 01f1f586-a407-1c9a-a0a3-1935de4a3253 |
| b-052 | SUCCEEDED | 6 | 01f1f586-a48d-11ea-bda0-cb244848eae3 |

Empty results are intended: b-014 (closed claims with a residual reserve: none) and b-030 (policies with zero or missing premium: none) are `edge` questions where the correct answer is "none".

## Coverage (own file)

`genie_ontology_modeled_knowledge_sdk.benchmark.coverage` (installed wheel 0.1.2) over `group_b.yml` and the three group B metric view YAMLs:

* Questions: 52 (ids `b-001` to `b-052`, unique).
* Per view: participations 16, policy_premium 16, policy_results 20 (minimum 12 each).
* Every measure and every dimension of the three views is tagged at least once (no "never asked about" problems, no unknown names).
* Type mix: breakdown 10, edge 6, filter 10, ratio 6, simple 3, synonym 10, time 7.
* Problems reported on this file alone, all set-level and expected: total 52 < 100; cross-view share 0%; type `cross_view` unused. These are met by the combined set (group_a.yml + cross_view.yml from sessions 10a/10c); the wave gate checks the combined set.

## Data observations relevant to grading

* `mv_marine_cargo_loss_ratio_policy_premium`: every policy is in USD, risk class CARGO INTERNATIONAL, line share 100%. Currency groupings return one row.
* `mv_marine_cargo_loss_ratio_participations`: amounts are in native currency (USD, GBP, EUR); expected SQL groups or filters by `Currency Code` and never sums across currencies.
* `mv_marine_cargo_loss_ratio_policy_results`: one valuation date (2026-12-10) and FX rate type ECLIPSE. Underwriting year 2026 has 2 nil-claim policies only.
* Loss ratios are fractions 0-1 (format percentage); a percentage answer is a `unit_mismatch`, not a wrong answer.
