{% snapshot customer_snapshot %}
{{
    config(
        unique_key = 'id',
        strategy = 'check',
        check_cols = ['emptyvalue_percentage','non_emptyvalue_percentage']
    )
}}
SELECT * FROM {{ ref('fact_percentage')}}

{% endsnapshot %}