-- Report r3 (Claims Operations Review), turn 6
-- Question: Which policy has the largest incurred loss, and how much is it?
SELECT policy_number, incurred_usd FROM crb_we_di_uat.published.claims_stats_policy_summary ORDER BY incurred_usd DESC LIMIT 1
