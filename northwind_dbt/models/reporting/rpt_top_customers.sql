select
    cu.customer_name,
    k.country_name,
    count(distinct f.order_id) as orders_count,
    sum(f.order_price)::numeric(12, 2) as revenue
from {{ ref('fact_order') }} f
join {{ ref('dim_customer') }} cu on cu.customer_id = f.customer_id
join {{ ref('dim_address') }} a on a.address_id = cu.address_id
join {{ ref('dim_city') }} ci on ci.city_id = a.city_id
join {{ ref('dim_country') }} k on k.country_id = ci.country_id
group by cu.customer_name, k.country_name
order by revenue desc
limit 10
