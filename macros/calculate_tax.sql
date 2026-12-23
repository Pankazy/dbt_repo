{% macro calculate_tax(amount_column, tax_rate) %}

    ({{ amount_column }} * {{ tax_rate }})

{% endmacro %}