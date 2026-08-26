--What is the total quantity sold per product category, per store, for the reporting period?

SELECT
    s.store_name,
    p.category,
    SUM(f.qty) AS total_quantity_sold
FROM [dwh_brightlearn_store].[dbo].[dwh_fact_transactions] f
JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_store] s
ON f.store_id = s.store_id
JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_product] p
ON f.product_id = p.product_id
GROUP BY
    s.store_name,
    p.category
ORDER BY
    s.store_name,
    p.category;

