WITH source AS (
    SELECT * FROM {{ source('tpch_raw','customer') }}
),

renamed AS (
    SELECT
        C_CUSTKEY AS customer_key,
        C_NAME AS customer_name,
        C_ACCTBAL AS acct_balance,
        C_MKTSEGMENT AS market_segment,

        CASE WHEN C_ACCTBAL > 0 THEN TRUE ELSE FALSE END AS is_positive_balance
    FROM source
)

SELECT * FROM renamed
