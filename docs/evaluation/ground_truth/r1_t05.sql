-- Report r1 (Portfolio Loss Ratio Review), turn 5
-- Question: How much of the total incurred loss is paid versus still outstanding?
SELECT SUM(paid_usd) AS paid_usd, SUM(outstanding_usd) AS outstanding_usd FROM crb_we_di_uat.published.claims_stats_policy_summary
