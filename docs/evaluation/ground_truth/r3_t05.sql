-- Report r3 (Claims Operations Review), turn 5
-- Question: What is the total outstanding claim amount in USD?
SELECT SUM(outstanding_usd) AS outstanding_usd FROM crb_we_di_uat.published.claims_stats_policy_summary
