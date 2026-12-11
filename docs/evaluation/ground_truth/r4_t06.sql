-- Report r4 (Underwriting Year and Large Loss Analysis), turn 6
-- Question: What is the claim frequency, claims per policy, by inception year?
SELECT YEAR(policy_inception) AS inception_year, ROUND(SUM(claims_count)/COUNT(*),4) AS claims_per_policy FROM crb_we_di_uat.published.claims_stats_policy_summary GROUP BY 1 ORDER BY 1
