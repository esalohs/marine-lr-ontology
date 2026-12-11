# Report Personas — marine_cargo_loss_ratio (session 18, wave 14)

Independent report simulation for the deployed Genie Agent `marine_cargo_loss_ratio_agent` (space id from `docs/deployment/deployment_results.md`). Personas and questions were written from `docs/semantics/`, `docs/data_profiles/` and the source tables only. No file under `docs/tuning/` and no agent instructions were read.

Ground truth: one SQL file per turn under `ground_truth/` (`r<report>_t<turn>.sql`), run read-only over the source tables in `crb_we_di_uat` (not the metric views). Conventions taken from `docs/semantics/loss_ratio.md` and `docs/data_profiles/data_model_summary.md`:
* Loss ratio = SUM(incurred_usd) / SUM(gross_premium_usd) over `published.claims_stats_policy_summary` (ratio of sums, never an average of per-policy ratios). Premium is gross written premium (earned premium proxy).
* Claim counts use COUNT(DISTINCT broker_claim_number); policy year = YEAR(policy_inception).
* USD amounts at the ECLIPSE rate type, valuation date 2026-12-10 (as stored in the policy summary).

Each report runs as one Genie conversation: turn 1 starts it, turns 2-8 are follow-ups in the same conversation.

## r1 — Portfolio Loss Ratio Review
Persona: Head of Marine Cargo underwriting preparing a quarterly portfolio review.
1. What is the overall loss ratio of the marine cargo portfolio?
2. What are the total gross written premium and total incurred loss in USD?
3. Break the loss ratio down by policy inception year.
4. Which inception year has the highest loss ratio?
5. How much of the total incurred loss is paid versus still outstanding?
6. What is the paid loss ratio for the whole portfolio?
7. How many policies are there in total, and how many of them had no claims?
8. What is the loss ratio for policies incepting in 2024?

## r2 — Client and Broker Office Performance
Persona: Broker account manager reviewing client and broker office books.
1. Show gross written premium, incurred loss and loss ratio by client.
2. Which client has the highest loss ratio?
3. How many policies and how many claims does WTW Brokers London have?
4. What is the loss ratio for WTW Brokers Singapore?
5. Which client has no incurred losses at all?
6. What share of total gross written premium comes from WTW Brokers London?
7. Who are the top 5 insureds by incurred loss?
8. What is the loss ratio for the insured Prairie Grain Co?

## r3 — Claims Operations Review
Persona: Marine cargo claims manager reviewing the claims book.
1. How many claims are there in total?
2. How many of those claims are open and how many are closed?
3. List the open claims with their policy number and loss date.
4. How many claims were there per accident year?
5. What is the total outstanding claim amount in USD?
6. Which policy has the largest incurred loss, and how much is it?
7. What is the average claim severity, meaning incurred loss in USD per claim, across the portfolio?
8. How many general average claims are there?

## r4 — Underwriting Year and Large Loss Analysis
Persona: Underwriting actuary separating the large loss from attritional experience.
1. What is the portfolio loss ratio if we exclude the large loss policy 91001M21?
2. Show the loss ratio by policy inception year, still excluding policy 91001M21.
3. What is the loss ratio by inception year for the client Various, including all its policies?
4. What is the average gross written premium per policy by inception year, across all clients?
5. How many policies incepted in 2025?
6. What is the claim frequency, claims per policy, by inception year?
7. Which policies incepting in 2023 had a loss ratio above 30%?
8. What is the combined incurred loss for policies incepting in 2022 and 2023?
