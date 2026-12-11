-- Report r2 (Client and Broker Office Performance), turn 1
-- Question: Show gross written premium, incurred loss and loss ratio by client.
SELECT client_name, SUM(gross_premium_usd) AS gwp_usd, SUM(incurred_usd) AS incurred_usd, ROUND(SUM(incurred_usd)/NULLIF(SUM(gross_premium_usd),0),4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY 1 ORDER BY 1
