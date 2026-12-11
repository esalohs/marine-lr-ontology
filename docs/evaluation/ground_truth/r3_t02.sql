-- Report r3 (Claims Operations Review), turn 2
-- Question: How many of those claims are open and how many are closed?
SELECT claim_status_code, COUNT(DISTINCT broker_claim_number) AS claims FROM crb_we_di_uat.published.loss_claims GROUP BY 1 ORDER BY 1
