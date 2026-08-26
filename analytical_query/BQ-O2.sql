--What was the total revenue per store, broken down by month, for the January–June 2024 period?

SELECT
    s.store_name,
    DATENAME(MONTH, d.transaction_date) AS month_name,
    MONTH(d.transaction_date) AS month_number,
    SUM(f.transaction_amount) AS total_revenue
FROM [dwh_brightlearn_store].[dbo].[dwh_fact_transactions] AS f
INNER JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_store] AS s
    ON f.store_id = s.store_id
INNER JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_date] AS d
    ON f.date_id = d.dateid
WHERE d.transaction_date BETWEEN '2024-01-01' AND '2024-06-30'
GROUP BY
    s.store_name,
    DATENAME(MONTH, d.transaction_date),
    MONTH(d.transaction_date)
ORDER BY
    s.store_name,
    month_number;


