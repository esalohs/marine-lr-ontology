-- Report r3 (Claims Operations Review), turn 7
-- Question: What is the average claim severity, meaning incurred loss in USD per claim, across the portfolio?
SELECT ROUND(SUM(incurred_usd)/SUM(claims_count),2) AS avg_severity_usd FROM crb_we_di_uat.published.claims_stats_policy_summary
