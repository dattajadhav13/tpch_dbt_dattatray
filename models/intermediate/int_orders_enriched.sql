SELECT
    li.order_key,
    li.part_key,
    li.quantity,
    li.extended_price,
    li.discount,
    li.effective_revenue,

    o.customer_key,
    o.order_status,
    o.order_priority,
    o.order_year,
    o.order_date,

    p.part_type,
    p.brand,

    li.is_returned

FROM {{ ref('stg_lineitems') }} li
LEFT JOIN {{ ref('stg_orders') }} o
    ON li.order_key = o.order_key
LEFT JOIN {{ ref('stg_parts') }} p
    ON li.part_key = p.part_key
    