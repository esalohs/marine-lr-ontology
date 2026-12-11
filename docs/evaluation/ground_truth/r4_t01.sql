-- Report r4 (Underwriting Year and Large Loss Analysis), turn 1
-- Question: What is the portfolio loss ratio if we exclude the large loss policy 91001M21?
SELECT ROUND(SUM(incurred_usd)/SUM(gross_premium_usd),4) AS loss_ratio_ex_large FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE policy_number<>'91001M21'
