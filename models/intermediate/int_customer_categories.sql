SELECT
    o.ORDER_ID,
    o.CUSTOMER_ID,
    o.ORDER_AMOUNT,
    c.CATEGORY_NAME

FROM {{ ref('stg_orders') }} o

LEFT JOIN {{ ref('customer_categories') }} c
    ON o.CATEGORY_ID = c.CATEGORY_ID