{{ config(materialized='view') }}

SELECT
    CUSTOMER_ID,
    UPPER(TRIM(CUSTOMER_NAME)) AS CUSTOMER_NAME,
    UPPER(TRIM(CITY)) AS CITY,
    CREATED_AT
FROM {{ source('raw', 'customers') }}
WHERE CUSTOMER_ID IS NOT NULL