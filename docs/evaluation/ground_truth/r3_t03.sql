-- Report r3 (Claims Operations Review), turn 3
-- Question: List the open claims with their policy number and loss date.
SELECT DISTINCT broker_claim_number, policy_number, loss_date FROM crb_we_di_uat.published.claims_stats_claim_lines WHERE claim_status='Open' ORDER BY 1
