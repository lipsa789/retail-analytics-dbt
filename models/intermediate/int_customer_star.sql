select {{dbt_utils.star(from=ref('stg_customer'),except=['customer_comment']
)}}
from {{ref('stg_customer')}}