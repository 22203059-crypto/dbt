SELECT status FROM {{ref('stg_orders')}}
WHERE status NOT IN ('placed','shipped','completed','returned','return_pending')