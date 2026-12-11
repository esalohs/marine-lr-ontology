-- Report r1 (Portfolio Loss Ratio Review), turn 1
-- Question: What is the overall loss ratio of the marine cargo portfolio?
SELECT ROUND(SUM(incurred_usd)/SUM(gross_premium_usd),4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary
