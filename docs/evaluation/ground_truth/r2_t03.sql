-- Report r2 (Client and Broker Office Performance), turn 3
-- Question: How many policies and how many claims does WTW Brokers London have?
SELECT COUNT(*) AS policies, SUM(claims_count) AS claims FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE client_name='WTW Brokers London'
