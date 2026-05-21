{% set columns = adapter.get_columns_in_relation(
    ref('fact_customer_summary')
) %}

{% for column in columns %}

SELECT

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

    100) AS blank_percentage

FROM {{ ref('fact_customer_summary') }}

{% if not loop.last %}
UNION ALL
{% endif %}

{% endfor %}