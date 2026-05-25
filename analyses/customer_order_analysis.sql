SELECT 

    c.customer_id,

    c.first_name || ' ' || c.last_name AS customer_name,

    COUNT(o.id) AS total_orders

FROM {{ ref('stg_customers') }} c

LEFT JOIN {{ ref('stg_orders') }} o
    ON c.customer_id = o.customer_id

GROUP BY 
    c.customer_id,
    c.first_name,
    c.last_name

ORDER BY total_orders DESC