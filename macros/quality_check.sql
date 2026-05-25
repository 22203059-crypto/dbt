{% macro profile_model(model_name) %}
with profiling as(
{% set columns = adapter.get_columns_in_relation(
    ref(model_name)
) %}

{% for column in columns %}

SELECT
    '{{this.identifier}}' AS table_name,
    '{{ column.name }}' AS column_name,
            COUNT(1) as total_count,
            COUNT(
                CASE 
                 WHEN TRIM(CAST({{ column.name }} AS VARCHAR)) = '' OR {{column.name}} IS NULL 
                 THEN 1
                END
                ) AS emptyvalue_count,
            ROUND(
                ( emptyvalue_count *100 )/total_count, 
                2) as emptyvalue_percentage,
            ROUND(
                (COUNT({{column.name}}) * 100)/ total_count,
                2) as non_emptyvalue_percentage,
            CURRENT_TIMESTAMP AS created_at
FROM {{ ref(model_name) }}

{% if not loop.last %}
UNION ALL
{% endif %}

{% endfor %}
)

SELECT 
    row_number() OVER(ORDER BY 1) as id,
    *
FROM profiling

{% endmacro %}