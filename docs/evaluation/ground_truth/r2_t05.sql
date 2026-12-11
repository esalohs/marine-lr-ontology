-- Report r2 (Client and Broker Office Performance), turn 5
-- Question: Which client has no incurred losses at all?
SELECT client_name FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY 1 HAVING SUM(incurred_usd)=0
