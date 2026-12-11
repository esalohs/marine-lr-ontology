-- Report r4 (Underwriting Year and Large Loss Analysis), turn 5
-- Question: How many policies incepted in 2025?
SELECT COUNT(*) AS policies FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE YEAR(policy_inception)=2025
