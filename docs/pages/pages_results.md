# UC Pages results (session 07, build run 664960458259955)

Live upsert at 2026-12-11T16:41:55Z: `upsert_pages(terms, RestPagesClient(ws), domain_id=<sdk_config.json pages_domain_id>, dry_run=False, status="DRAFT")` (SDK 0.1.2 installed wheel). Domain: development domain (`sdk_config.json` `pages_domain_id`; id not written here). No domain was created.

Result: 30 terms, 30 created, 0 updated, 0 unchanged, 0 errors. All pages are `DRAFT`.

Verification: listing the domain returned 30 pages, all 30 created ids among them; `get_page` on each confirmed title = term, domain = configured domain, state `DRAFT`; a second dry run reported 30 `unchanged` (idempotent).

Tuning update (session 13, iteration 2, 2026-12-11): `Reporting Currency Conversion` (3d71394f-9910-4a3f-b817-667a2d066c99) updated (synonyms, body: USD-denominated vs USD-converted rule) with `only_ids` set to that page, status DRAFT; a follow-up dry run reported it `unchanged`.

Note: a same-title `Earned Premium` page exists in another domain (id 4fc9f7c1-2b84-48f5-a493-eac360d42973). It was not touched; this domain has its own page.

| Term | Action | Page id | Status | Domain / subdomain | Error |
| --- | --- | --- | --- | --- | --- |
| Accident Year | created | c6c41614-c553-4b0b-851e-c0501c49e981 | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
| Adjustment Premium | created | 0867c5b4-25b3-49f6-a350-1ed80477a0af | DRAFT | marine_cargo_loss_ratio / underwriting |  |
| Broker Claim Reference | created | 2428458a-077e-48f4-a2e1-e1686b77bf9d | DRAFT | marine_cargo_loss_ratio / claims |  |
| Claim Frequency | created | 72f0b383-b4d7-4719-9049-3f303c8bb9b7 | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
| Claim Severity | created | 2ac47d00-f674-47f7-ad3d-3862444704ba | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
| Claim Status | created | 558a1301-0b75-4043-8629-6ec8a424d437 | DRAFT | marine_cargo_loss_ratio / claims |  |
| Conveyance Limit | created | d5252bc7-57a6-4766-8ccc-5c276b3d2f38 | DRAFT | marine_cargo_loss_ratio / claims |  |
| Deposit Premium | created | 7b5632dd-d742-4441-a5d1-8600de46961e | DRAFT | marine_cargo_loss_ratio / underwriting |  |
| Earned Premium | created | e39312d3-b7c7-46eb-83d1-2eb2aab354fb | DRAFT | marine_cargo_loss_ratio / underwriting |  |
| General Average | created | 66f4cf38-2000-46a6-a4a4-1e9634f61d99 | DRAFT | marine_cargo_loss_ratio / claims |  |
| General Average Loss Ratio | created | 80e5c3fd-f70f-491b-bf6e-8407a942f620 | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
| Gross Written Premium | created | 8ef21a69-c09e-4175-9c74-aabce95bdeb0 | DRAFT | marine_cargo_loss_ratio / underwriting |  |
| Incurred Loss | created | d441916b-c231-4af5-ac16-1faaf0e18996 | DRAFT | marine_cargo_loss_ratio / claims |  |
| Institute Cargo Clauses | created | 78114da7-e800-4eb5-9110-23563319c4a1 | DRAFT | marine_cargo_loss_ratio / underwriting |  |
| Line Share | created | b23d905f-c964-49f5-8883-21a4a4db15d7 | DRAFT | marine_cargo_loss_ratio / underwriting |  |
| Loss Ratio | created | f92ee3ff-e7f2-436f-b0f4-6cb3df46dfb7 | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
| Net Incurred Loss | created | 5c95ca19-cef6-4fad-b549-23ccdb39f819 | DRAFT | marine_cargo_loss_ratio / claims |  |
| Net Loss Ratio | created | 17fd70b2-363f-47d3-b579-bbdd5744933b | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
| Open Cover | created | 1fc9353d-eaa6-4961-b10b-121305edd953 | DRAFT | marine_cargo_loss_ratio / underwriting |  |
| Outstanding Claim | created | 98f6cbd1-c0a6-414c-8613-a7e3bba0eecc | DRAFT | marine_cargo_loss_ratio / claims |  |
| Paid Loss | created | b50cef46-05d4-4496-b4c8-aaee989fa9bf | DRAFT | marine_cargo_loss_ratio / claims |  |
| Paid Loss Ratio | created | d13f124e-a898-4cf1-b1fb-51132ea956ff | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
| Particular Average | created | 57b85433-d329-417b-9220-aae3fea2fd81 | DRAFT | marine_cargo_loss_ratio / claims |  |
| Recovery | created | 6370c1ce-cb61-49b9-9e48-905e73392047 | DRAFT | marine_cargo_loss_ratio / claims |  |
| Reporting Currency Conversion | created | 3d71394f-9910-4a3f-b817-667a2d066c99 | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
| Salvage | created | 72998918-e4ee-4273-8585-9199c4f909aa | DRAFT | marine_cargo_loss_ratio / claims |  |
| Subrogation | created | c81a8043-ef15-472a-8193-678d6980c3d8 | DRAFT | marine_cargo_loss_ratio / claims |  |
| Subscription Market | created | f2c067e2-4b6c-4f9c-8c78-981ec785768f | DRAFT | marine_cargo_loss_ratio / underwriting |  |
| Sue and Labour | created | fec03b48-bd2b-4c19-a1f6-eb8ad07ab93c | DRAFT | marine_cargo_loss_ratio / claims |  |
| Underwriting Year | created | 6fe4ab87-830a-48b5-b090-756454608159 | DRAFT | marine_cargo_loss_ratio / loss_ratio |  |
