-- Report r1 (Portfolio Loss Ratio Review), turn 2
-- Question: What are the total gross written premium and total incurred loss in USD?
SELECT SUM(gross_premium_usd) AS gross_written_premium_usd, SUM(incurred_usd) AS incurred_loss_usd FROM crb_we_di_uat.published.claims_stats_policy_summary
