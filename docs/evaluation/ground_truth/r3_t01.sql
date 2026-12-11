-- Report r3 (Claims Operations Review), turn 1
-- Question: How many claims are there in total?
SELECT COUNT(DISTINCT broker_claim_number) AS claims FROM crb_we_di_uat.published.loss_claims
