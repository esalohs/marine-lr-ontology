-- Report r4 (Underwriting Year and Large Loss Analysis), turn 3
-- Question: What is the loss ratio by inception year for the client Various, including all its policies?
SELECT YEAR(policy_inception) AS inception_year, ROUND(SUM(incurred_usd)/NULLIF(SUM(gross_premium_usd),0),4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE client_name='Various' GROUP BY 1 ORDER BY 1
