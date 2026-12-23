{{ config(materialized='view') }}

WITH payment_summary AS (

    SELECT
        ORDER_ID,
        COUNT(*) AS PAYMENT_COUNT,
        SUM(PAYMENT_AMOUNT) AS TOTAL_PAYMENT_AMOUNT,
        MAX(UPDATED_AT) AS PAYMENT_UPDATED_AT
    FROM {{ ref('stg_payments') }}
    GROUP BY ORDER_ID

),

order_details AS (

    SELECT
        o.ORDER_ID,
        o.CUSTOMER_ID,
        c.CUSTOMER_NAME,
        c.CITY,
        o.ORDER_DATE,

        oi.ORDER_ITEM_ID,
        oi.PRODUCT_NAME,
        oi.QUANTITY,
        oi.UNIT_PRICE,
        oi.ITEM_AMOUNT,

        COALESCE(p.PAYMENT_COUNT, 0) AS PAYMENT_COUNT,
        COALESCE(p.TOTAL_PAYMENT_AMOUNT, 0)
            AS TOTAL_PAYMENT_AMOUNT,

        o.UPDATED_AT AS ORDER_UPDATED_AT,
        oi.UPDATED_AT AS ITEM_UPDATED_AT,
        p.PAYMENT_UPDATED_AT

    FROM {{ ref('stg_orders') }} o

    INNER JOIN {{ ref('stg_customers') }} c
        ON o.CUSTOMER_ID = c.CUSTOMER_ID

    INNER JOIN {{ ref('stg_order_items') }} oi
        ON o.ORDER_ID = oi.ORDER_ID

    LEFT JOIN payment_summary p
        ON o.ORDER_ID = p.ORDER_ID

)

SELECT *
FROM order_details