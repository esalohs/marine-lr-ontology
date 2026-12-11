-- Report r2 (Client and Broker Office Performance), turn 2
-- Question: Which client has the highest loss ratio?
SELECT client_name, ROUND(SUM(incurred_usd)/NULLIF(SUM(gross_premium_usd),0),4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY 1 ORDER BY 2 DESC LIMIT 1
