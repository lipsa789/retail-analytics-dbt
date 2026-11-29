select 
customer_id,
customer_name,
market_segment,
account_balance
from {{ref('stg_customer')}}
where customer_id>750