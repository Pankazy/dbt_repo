{{
    config(
        materialized='incremental',
        unique_key='ORDER_ID',
        incremental_strategy='merge'
    )
}}

WITH source_data AS (

    SELECT
        ORDER_ID,
        CUSTOMER_ID,
        ORDER_AMOUNT,
        ORDER_DATE,
        UPDATED_AT

    FROM {{ source('raw', 'orders') }}

    {% if is_incremental() %}

        WHERE UPDATED_AT >= (
            SELECT COALESCE(
                DATEADD(day, -3, MAX(UPDATED_AT)),
                '1900-01-01'::TIMESTAMP_NTZ
            )
            FROM {{ this }}
        )

    {% endif %}
),

deduplicated AS (

    SELECT *
    FROM source_data

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY ORDER_ID
        ORDER BY UPDATED_AT DESC
    ) = 1

)

SELECT *
FROM deduplicated