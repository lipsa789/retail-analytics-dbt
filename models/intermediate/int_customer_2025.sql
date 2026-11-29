select 
customer_id,
customer_name,
market_segment
from {{ref('stg_customer')}}
where customer_id<=750