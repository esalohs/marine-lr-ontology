-- Report r2 (Client and Broker Office Performance), turn 7
-- Question: Who are the top 5 insureds by incurred loss?
SELECT insured_name, SUM(incurred_usd) AS incurred_usd FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY 1 ORDER BY 2 DESC LIMIT 5
