SELECT *
FROM {{ ref('stg_lineitems') }}
WHERE discount > 0.10
