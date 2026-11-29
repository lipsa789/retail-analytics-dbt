select 
c.customer_id,
c.customer_name,
c.customer_address,
c.national_id,
c.customer_phone,
c.account_balance,
c.market_segment,
m.business_category
from {{ref('stg_customer')}} c
left join {{ref('market_segment_mappings')}} m on 
c.market_segment=m.market_segment