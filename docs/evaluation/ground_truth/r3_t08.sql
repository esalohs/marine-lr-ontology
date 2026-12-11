-- Report r3 (Claims Operations Review), turn 8
-- Question: How many general average claims are there?
SELECT COUNT(DISTINCT broker_claim_number) AS general_average_claims FROM crb_we_di_uat.published.claims_stats_claim_lines WHERE interest='general average'
