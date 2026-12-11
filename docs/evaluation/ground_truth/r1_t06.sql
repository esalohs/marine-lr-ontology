-- Report r1 (Portfolio Loss Ratio Review), turn 6
-- Question: What is the paid loss ratio for the whole portfolio?
SELECT ROUND(SUM(paid_usd)/SUM(gross_premium_usd),4) AS paid_loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary
