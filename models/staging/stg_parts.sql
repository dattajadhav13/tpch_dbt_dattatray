WITH source AS (
    SELECT * FROM {{ source('tpch_raw','part') }}
),

renamed AS (
    SELECT
        P_PARTKEY AS part_key,
        P_TYPE AS part_type,
        P_BRAND AS brand,
        P_SIZE AS size,
        P_RETAILPRICE AS retail_price,

        {{ format_usd('P_RETAILPRICE') }} AS price_formatted,

        CASE WHEN P_SIZE > 25 THEN TRUE ELSE FALSE END AS is_large_part
    FROM source
)

SELECT * FROM renamed