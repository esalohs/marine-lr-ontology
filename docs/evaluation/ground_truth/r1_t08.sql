-- Report r1 (Portfolio Loss Ratio Review), turn 8
-- Question: What is the loss ratio for policies incepting in 2024?
SELECT ROUND(SUM(incurred_usd)/SUM(gross_premium_usd),4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE YEAR(policy_inception)=2024
