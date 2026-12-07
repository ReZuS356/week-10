select
    d.year,
    d.month_id as month,
    m.month_name,
    count(distinct f.order_id) as orders_count,
    sum(f.order_price)::numeric(12, 2) as revenue
from {{ ref('fact_order') }} f
join {{ ref('dim_date') }} d on d.date_id = f.date_id
join {{ ref('dim_month') }} m on m.month_id = d.month_id
group by d.year, d.month_id, m.month_name
order by d.year, d.month_id
