{{
    config(
        materialized='incremental',
        unique_key='ORDER_ID',
        incremental_strategy='merge'
    )
}}

WITH order_rollup AS (

    SELECT
        ORDER_ID,
        CUSTOMER_ID,
        CUSTOMER_NAME,
        CITY,
        ORDER_DATE,

        SUM(ITEM_AMOUNT) AS ORDER_AMOUNT,
        SUM(QUANTITY) AS TOTAL_QUANTITY,
        COUNT(DISTINCT ORDER_ITEM_ID) AS TOTAL_ITEMS,

        MAX(TOTAL_PAYMENT_AMOUNT) AS TOTAL_PAYMENT_AMOUNT,

        GREATEST_IGNORE_NULLS(
            MAX(ORDER_UPDATED_AT),
            MAX(ITEM_UPDATED_AT),
            MAX(PAYMENT_UPDATED_AT)
        ) AS UPDATED_AT

    FROM {{ ref('int_order_details') }}

    GROUP BY
        ORDER_ID,
        CUSTOMER_ID,
        CUSTOMER_NAME,
        CITY,
        ORDER_DATE

)

SELECT *
FROM order_rollup

{% if is_incremental() %}

WHERE UPDATED_AT >= DATEADD(
    DAY,
    -3,
    (SELECT COALESCE(
        MAX(UPDATED_AT),
        '1900-01-01'::TIMESTAMP_NTZ
    ) FROM {{ this }})
)

{% endif %}