SELECT
    c.customer_key,
    c.customer_name,
    c.market_segment,
    c.acct_balance,

    COUNT(m.order_key) AS total_orders,
    SUM(m.total_effective_revenue) AS total_revenue,
    AVG(m.total_effective_revenue) AS avg_order_value,

    MIN(m.order_date) AS first_order_date,
    MAX(m.order_date) AS last_order_date,

    DATEDIFF('day', MIN(m.order_date), MAX(m.order_date)) AS days_as_customer,

    CASE
        WHEN SUM(m.total_effective_revenue) > 2000000 THEN 'PLATINUM'
        WHEN SUM(m.total_effective_revenue) > 1000000 THEN 'GOLD'
        WHEN SUM(m.total_effective_revenue) > 500000 THEN 'SILVER'
        ELSE 'BRONZE'
    END AS spend_tier

FROM {{ ref('mart_order_summary') }} m
JOIN {{ ref('stg_customers') }} c
    ON m.customer_key = c.customer_key

GROUP BY 1,2,3,4
