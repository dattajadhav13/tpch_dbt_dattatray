SELECT
    order_key,
    customer_key,
    order_date,
    order_status,
    order_priority,

    COUNT(*) AS total_line_items,
    SUM(quantity) AS total_quantity,
    SUM(extended_price) AS total_extended_price,
    SUM(effective_revenue) AS total_effective_revenue,

    SUM(extended_price - effective_revenue) AS total_discount_amount,
    AVG(discount) AS avg_discount_pct,

    MAX(CASE WHEN is_returned THEN 1 ELSE 0 END) = 1 AS has_returned_items

FROM {{ ref('int_orders_enriched') }}
GROUP BY 1,2,3,4,5
