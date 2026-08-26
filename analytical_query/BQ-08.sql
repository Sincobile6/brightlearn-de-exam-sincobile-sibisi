--Based on the June 2024 inventory snapshot embedded in the source data,
--which store-product combinations currently have stock levels below their reorder threshold?

SELECT
    s.store_name,
    p.product_name,
    f.qty,
    f.reorder_threshold
FROM [dwh_brightlearn_store].[dbo].[dwh_fact_transactions] f
JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_store] s
ON f.store_id = s.store_id
JOIN [dwh_brightlearn_store].[dbo].[dwh_dim_product] p
ON f.product_id = p.product_id
inner join [dwh_brightlearn_store].[dbo].[dwh_dim_date] d
on f.date_id = d.dateid
WHERE
    MONTH(d.transaction_date) = 6
    AND YEAR(d.transaction_date) = 2024
    AND f.qty < f.reorder_threshold
ORDER BY
    s.store_name,
    p.product_name;