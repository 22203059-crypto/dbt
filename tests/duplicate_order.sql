SELECT id, count(*) 
FROM {{ref('stg_orders')}}
GROUP BY id
HAVING COUNT(*) > 1