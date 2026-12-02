{% macro is_price_outlier(fuel_type, price) %}
    (
        ({{ fuel_type }} in ('e85', 'gplc') and ({{ price }} < 0.5 or {{ price }} > 1.8))
        or ({{ fuel_type }} not in ('e85', 'gplc') and ({{ price }} < 1.0 or {{ price }} > 3.5))
    )
{% endmacro %}