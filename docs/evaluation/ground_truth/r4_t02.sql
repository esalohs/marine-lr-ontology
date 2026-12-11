-- Report r4 (Underwriting Year and Large Loss Analysis), turn 2
-- Question: Show the loss ratio by policy inception year, still excluding policy 91001M21.
SELECT YEAR(policy_inception) AS inception_year, ROUND(SUM(incurred_usd)/NULLIF(SUM(gross_premium_usd),0),4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE policy_number<>'91001M21' GROUP BY 1 ORDER BY 1
