{%snapshot customer_snapshot %}
{{config(
    target_schema='snapshots',
    unique_key='customer_id',
    strategy='check',
    check_cols=['customer_name','customer_address','national_id',
    'customer_phone','account_balance','market_segment']
)}}
select * from {{ref('stg_customer')}}
{% endsnapshot %}