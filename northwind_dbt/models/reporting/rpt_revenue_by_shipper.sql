select
    s.shipper_name,
    count(distinct f.order_id) as orders_count,
    sum(f.order_price)::numeric(12, 2) as revenue
from {{ ref('fact_order') }} f
join {{ ref('dim_shipper') }} s on s.shipper_id = f.shipper_id
group by s.shipper_name
order by revenue desc
