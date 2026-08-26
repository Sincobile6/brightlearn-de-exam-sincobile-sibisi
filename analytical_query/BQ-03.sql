--What is the month-over-month revenue growth rate across all stores combined?

WITH MonthlyRevenue AS (
    SELECT
        MONTH(d.transaction_date) AS month_number,
        DATENAME(MONTH, d.transaction_date) AS month_name,
        SUM(f.transaction_amount) AS total_revenue
    FROM dwh_fact_transactions AS f
    INNER JOIN dwh_dim_date AS d
        ON f.date_id = d.dateid
    GROUP BY
        MONTH(d.transaction_date),
        DATENAME(MONTH, d.transaction_date)
)

SELECT
    month_name,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY month_number) AS previous_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY month_number))
        * 100.0 /
        LAG(total_revenue) OVER (ORDER BY month_number),
        2
    ) AS growth_rate
FROM MonthlyRevenue
ORDER BY month_number;
