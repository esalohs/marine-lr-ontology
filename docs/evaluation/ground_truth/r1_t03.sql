-- Report r1 (Portfolio Loss Ratio Review), turn 3
-- Question: Break the loss ratio down by policy inception year.
SELECT YEAR(policy_inception) AS inception_year, ROUND(SUM(incurred_usd)/NULLIF(SUM(gross_premium_usd),0),4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY 1 ORDER BY 1
