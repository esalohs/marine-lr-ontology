-- Report r2 (Client and Broker Office Performance), turn 8
-- Question: What is the loss ratio for the insured Prairie Grain Co?
SELECT ROUND(SUM(incurred_usd)/SUM(gross_premium_usd),4) AS loss_ratio FROM crb_we_di_uat.published.claims_stats_policy_summary WHERE insured_name='Prairie Grain Co'
