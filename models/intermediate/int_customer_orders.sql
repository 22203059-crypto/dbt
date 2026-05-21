SELECT  
    c.customer_id,
    c.first_name,
    c.last_name,
    
    o.id,
    o.order_date,
    o.status
FROM {{ref('stg_customers')}} c
LEFT JOIN {{ref('stg_orders')}} o
ON c.customer_id = o.customer_id