--Who are the top 10 loyalty customers ranked by total spend over the reporting period?

SELECT TOP 10
    c.customer_first_name,
    c.customer_loyalty_tier,
    SUM(f.transaction_amount) AS total_spend
FROM [dwh_brightlearn_store].[dbo].[dwh_fact_transactions] f
JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_customer] c
ON f.customer_id = c.customer_id
GROUP BY
    c.customer_first_name,
    c.customer_loyalty_tier
ORDER BY
    total_spend DESC;
