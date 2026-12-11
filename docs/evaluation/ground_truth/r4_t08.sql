-- Report r4 (Underwriting Year and Large Loss Analysis), turn 8
-- Question: What is the combined incurred loss for policies incepting in 2022 and 2023?
SELECT SUM(incurred_usd) AS incurred_usd FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE YEAR(policy_inception) IN (2022,2023)
