-- Report r2 (Client and Broker Office Performance), turn 6
-- Question: What share of total gross written premium comes from WTW Brokers London?
SELECT ROUND(SUM(CASE WHEN client_name='WTW Brokers London' THEN gross_premium_usd ELSE 0 END)/SUM(gross_premium_usd),4) AS gwp_share FROM crb_we_di_uat.published.claims_stats_policy_summary
