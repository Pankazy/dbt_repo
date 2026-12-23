SELECT *
FROM {{ ref('stg_orders') }}
WHERE ORDER_AMOUNT <= 0