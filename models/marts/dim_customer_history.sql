{{ config(materialized='table') }}

SELECT
    CUSTOMER_ID,
    CUSTOMER_NAME,
    CITY,
    DBT_VALID_FROM AS VALID_FROM,
    DBT_VALID_TO AS VALID_TO,

    CASE
        WHEN DBT_VALID_TO IS NULL THEN TRUE
        ELSE FALSE
    END AS IS_CURRENT

FROM {{ ref('customers_snapshot') }}
