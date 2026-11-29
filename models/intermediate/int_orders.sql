--added a new line to test the changes
{{config(materialized='incremental',
incremental_strategy='merge',
unique_key='order_id')}}
with order_detail as(select distinct order_id from {{ref('int_order_line_items')}}
{% if is_incremental() %}

        WHERE order_date >= DATEADD(
            DAY,
            -7,
            CURRENT_DATE()
        )

{% endif %}),
order_detected as(select 
ol.order_id,
ol.customer_id,
ol.order_date,
ol.order_status,
count(*) as total_line_items,
sum(ol.quantity) as total_quanity,
sum(ol.net_line_amount) as total_net_amount
from 
{{ref('int_order_line_items')}} ol
inner join order_detail o on ol.order_id=o.order_id
group by ol.order_id,
ol.customer_id,
ol.order_date,
ol.order_status)
select * from order_detected