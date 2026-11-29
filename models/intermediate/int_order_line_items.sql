
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status,

    l.part_id,
    l.supplier_id,
    l.line_number,
    l.quantity,
    l.extended_price,
    l.discount,
    l.tax,

    l.extended_price * (1 - l.discount) AS discounted_amount,

    l.extended_price
        * (1 - l.discount)
        * (1 + l.tax) AS net_line_amount

FROM {{ ref('stg_orders') }} o

INNER JOIN {{ ref('stg_lineitem') }} l
    ON o.order_id = l.order_id
