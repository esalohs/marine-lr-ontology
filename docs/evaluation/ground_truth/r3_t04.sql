-- Report r3 (Claims Operations Review), turn 4
-- Question: How many claims were there per accident year?
SELECT YEAR(accident_date) AS accident_year, COUNT(DISTINCT broker_claim_number) AS claims FROM crb_we_di_uat.published.loss_claims GROUP BY 1 ORDER BY 1
