SELECT 
    id,
    user_id AS customer_id,
    order_date,
    status
FROM {{source('raw','raw_orders')}}