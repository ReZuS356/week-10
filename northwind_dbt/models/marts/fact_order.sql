select
    od.order_detail_id,
    od.order_id,
    o.customer_id,
    od.product_id,
    o.employee_id,
    o.shipper_id,
    d.date_id,
    t.time_id,
    od.quantity,
    od.quantity * p.price as order_price
from {{ ref('stg_orderdetails') }} od
join {{ ref('stg_orders') }} o on o.order_id = od.order_id
join {{ ref('stg_products') }} p on p.product_id = od.product_id
join {{ ref('dim_date') }} d on d.order_date = o.order_day
join {{ ref('dim_time') }} t on t.time_id = to_char(o.order_time, 'HH24MISS')::int
