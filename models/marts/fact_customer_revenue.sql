SELECT 
    customer_id,

    COUNT(id) AS total_orders,

    CONCAT(first_name, ' ', last_name) AS customer_name

FROM {{ ref('int_customer_orders') }}

GROUP BY
    customer_id,
    first_name,
    last_name