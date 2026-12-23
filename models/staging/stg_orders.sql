{{ config(materialized='view') }}

SELECT
    ORDER_ID,
    CUSTOMER_ID,
    ORDER_AMOUNT,
    ORDER_DATE,
    UPDATED_AT
FROM {{ source('raw', 'orders') }}
WHERE
    ORDER_ID IS NOT NULL
    AND CUSTOMER_ID IS NOT NULL
    AND ORDER_AMOUNT > 0