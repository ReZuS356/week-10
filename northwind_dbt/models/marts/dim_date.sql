select
    to_char(order_day, 'YYYYMMDD')::int as date_id,
    order_day as order_date,
    extract(week from order_day)::int as week,
    extract(year from order_day)::int as year,
    extract(isodow from order_day)::int as day_id,
    extract(month from order_day)::int as month_id,
    extract(quarter from order_day)::int as quarter_id
from (
    select distinct order_day
    from {{ ref('stg_orders') }}
) d
