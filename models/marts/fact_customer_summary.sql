SELECT

    c.customer_id,

    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,

    c.first_name,

    c.last_name,

    o.id,

    o.order_date,

    o.status,

    p.payment_method,

    p.amount,

    COUNT(o.id) OVER (
        PARTITION BY c.customer_id
    ) AS total_orders,

    SUM(p.amount) OVER (
        PARTITION BY c.customer_id
    ) AS total_revenue,

    AVG(p.amount) OVER (
        PARTITION BY c.customer_id
    ) AS avg_order_value,

    CASE
        WHEN p.amount > 500 THEN 'High Value'
        WHEN p.amount IS NULL THEN NULL
        ELSE 'Regular'
    END AS customer_segment,

    NULLIF(p.amount, 0) AS cleaned_amount,

    CASE
        WHEN o.status IS NULL THEN 'Unknown'
        ELSE o.status
    END AS final_order_status

FROM {{ ref('stg_customers') }} c

LEFT JOIN {{ ref('stg_orders') }} o
    ON c.customer_id = o.customer_id

LEFT JOIN {{ ref('stg_payments') }} p
    ON o.id = p.order_id