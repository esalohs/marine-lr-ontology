-- Report r4 (Underwriting Year and Large Loss Analysis), turn 7
-- Question: Which policies incepting in 2023 had a loss ratio above 30%?
SELECT policy_number, ROUND(incurred_usd/gross_premium_usd,4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE YEAR(policy_inception)=2023 AND incurred_usd/gross_premium_usd>0.30 ORDER BY 1
