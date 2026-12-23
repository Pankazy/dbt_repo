SELECT
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY,

    o.ORDER_ID,
    o.ORDER_AMOUNT,
    o.ORDER_DATE

FROM {{ ref('stg_customers') }} c

INNER JOIN {{ ref('stg_orders') }} o

    ON c.CUSTOMER_ID = o.CUSTOMER_ID