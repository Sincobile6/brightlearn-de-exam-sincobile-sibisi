--What is the average transaction value broken down by customer loyalty tier (Bronze, Silver, Gold)?

SELECT
    c.customer_loyalty_tier,
    AVG(f.transaction_amount) AS average_transaction_value

FROM [dwh_brightlearn_store].[dbo].[dwh_fact_transactions] f
JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_customer] c
ON f.customer_id = c.customer_id
GROUP BY
    c.customer_loyalty_tier
ORDER BY
    c.customer_loyalty_tier;

