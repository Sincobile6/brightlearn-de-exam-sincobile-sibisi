--Which registered loyalty customers have not made a purchase since 28 April 2024? 
--These customers must be flagged for a targeted win-back campaign.

SELECT
   c.customer_first_name,
   c.customer_loyalty_tier,
   d.transaction_date
FROM [dwh_brightlearn_store].[dbo].[dwh_fact_transactions] f 
inner join [dwh_brightlearn_store].[dbo].[dwh_dim_customer] c
on f.customer_id = c.customer_id 
inner join [dwh_brightlearn_store].[dbo].[dwh_dim_date] d
 on f.date_id = d.dateid
WHERE
    d.transaction_date < '2024-04-28'
    AND  c.customer_loyalty_tier IS NOT NULL;
