-- Report r1 (Portfolio Loss Ratio Review), turn 7
-- Question: How many policies are there in total, and how many of them had no claims?
SELECT COUNT(*) AS policies, SUM(CASE WHEN claims_count=0 THEN 1 ELSE 0 END) AS nil_claim_policies FROM crb_we_di_uat.published.claims_stats_policy_summary
