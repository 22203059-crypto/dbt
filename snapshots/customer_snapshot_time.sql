{% snapshot customer_snapshot_time %}

{{
    config(
        unique_key = 'id',
        strategy = 'timestamp',
        updated_at = 'created_at'
    )
}}

SELECT * FROM {{ref('fact_percentage')}}

{% endsnapshot %}
