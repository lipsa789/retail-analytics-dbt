select 
C_CUSTKEY as customer_id,
trim(C_NAME) as customer_name,
trim(C_ADDRESS) as customer_address,
C_NATIONKEY as national_id,
trim(C_PHONE) as customer_phone,
cast(C_ACCTBAL as number(18,2)) as account_balance,
upper(trim(C_MKTSEGMENT)) as market_segment,
trim(C_COMMENT) as customer_comment
from {{source('retail_raw','customer')}}