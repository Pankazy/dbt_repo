{% macro standardize_customer(column_name) %}

    NULLIF(
        UPPER(TRIM({{ column_name }})),
        ''
    )

{% endmacro %}