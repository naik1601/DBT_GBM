{% macro multiply(x, y) %}
    cast({{ x }} as numeric) * cast({{ y }} as int)
{% endmacro %}