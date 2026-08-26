--BQ-01
--What were the top 5 best-selling products by total revenue between January and June 2024?


SELECT TOP 5
    pro.product_name,
    SUM(f.transaction_amount) AS total_transaction_amount
FROM [dwh_brightlearn_store].[dbo].[dwh_fact_transactions] AS f
INNER JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_product] AS pro
    ON f.product_id = pro.product_id
INNER JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_date] AS d
    ON f.date_id = d.dateid
WHERE d.transaction_date BETWEEN '2024-01-01' AND '2024-06-30'
GROUP BY pro.product_name
ORDER BY total_transaction_amount DESC;

