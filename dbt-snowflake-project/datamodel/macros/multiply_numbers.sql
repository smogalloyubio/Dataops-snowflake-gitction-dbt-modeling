{% macro multiply_numbers(col_a, col_b, scale=2) %}
    coalesce({{ col_a }}, 0)::number(38, 6) * coalesce({{ col_b }}, 0)::number(38, 6)
    {%- if scale is not none -%}
        ::number(38, {{ scale }})
    {%- endif -%}
{% endmacro %}