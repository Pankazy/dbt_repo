{{ config(materialized='view') }}

SELECT
    ORDER_ITEM_ID,
    ORDER_ID,
    UPPER(TRIM(PRODUCT_NAME)) AS PRODUCT_NAME,
    QUANTITY,
    UNIT_PRICE,
    QUANTITY * UNIT_PRICE AS ITEM_AMOUNT,
    UPDATED_AT
FROM {{ source('raw', 'order_items') }}
WHERE
    ORDER_ITEM_ID IS NOT NULL
    AND ORDER_ID IS NOT NULL
    AND QUANTITY > 0
    AND UNIT_PRICE > 0