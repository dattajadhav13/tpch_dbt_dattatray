WITH source AS (
    SELECT * FROM {{ source('tpch_raw','orders') }}
),

renamed AS (
    SELECT
        O_ORDERKEY AS order_key,
        O_CUSTKEY AS customer_key,
        O_ORDERSTATUS AS order_status,
        O_TOTALPRICE AS total_price,
        O_ORDERDATE AS order_date,
        O_ORDERPRIORITY AS order_priority,

        YEAR(O_ORDERDATE) AS order_year,
        MONTH(O_ORDERDATE) AS order_month,
        MONTHNAME(O_ORDERDATE) AS order_month_name,
        DAYNAME(O_ORDERDATE) AS order_day_of_week
    FROM source
)

SELECT * FROM renamed