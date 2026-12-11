-- Report r4 (Underwriting Year and Large Loss Analysis), turn 4
-- Question: What is the average gross written premium per policy by inception year, across all clients?
SELECT YEAR(policy_inception) AS inception_year, ROUND(AVG(gross_premium_usd),2) AS avg_gwp_usd FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY 1 ORDER BY 1
