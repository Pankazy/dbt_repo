{% snapshot customers_snapshot %}

{{
    config(
        target_schema='DBT_SNAPSHOTS',
        unique_key='CUSTOMER_ID',
        strategy='check',
        check_cols=['CUSTOMER_NAME', 'CITY']
    )
}}

SELECT
    CUSTOMER_ID,
    CUSTOMER_NAME,
    CITY,
    CREATED_AT

FROM {{ source('raw', 'customers') }}

{% endsnapshot %}