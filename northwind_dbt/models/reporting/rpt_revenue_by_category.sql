select
    c.category_name,
    count(distinct f.order_id) as orders_count,
    sum(f.quantity) as units_sold,
    sum(f.order_price)::numeric(12, 2) as revenue
from {{ ref('fact_order') }} f
join {{ ref('dim_product') }} p on p.product_id = f.product_id
join {{ ref('dim_category') }} c on c.category_id = p.category_id
group by c.category_name
order by revenue desc
