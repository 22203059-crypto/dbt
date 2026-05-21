{% macro profile_model(model_name) %}

{% set columns = adapter.get_columns_in_relation(
    ref(model_name)
) %}

{% for column in columns %}

SELECT

    '{{ model_name }}' AS model_name,

    '{{ column.name }}' AS column_name,

    COALESCE(

        ROUND(
            COUNT(
                CASE
                    WHEN {{ column.name }} IS NULL THEN 1
                END
            ) * 100.0
            /
            COUNT(*),
            2
        ),

    0) AS null_percentage,

    COALESCE(

        ROUND(
            COUNT(
                CASE
                    WHEN TRIM(CAST({{ column.name }} AS VARCHAR)) = ''
                    THEN 1
                END
            ) * 100.0
            /
            COUNT(*),
            2
        ),

    0) AS blank_percentage

FROM {{ ref(model_name) }}

{% if not loop.last %}
UNION ALL
{% endif %}

{% endfor %}

{% endmacro %}