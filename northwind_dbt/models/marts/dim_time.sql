select
    to_char(order_time, 'HH24MISS')::int as time_id,
    extract(minute from order_time)::int as minute,
    extract(second from order_time)::int as second,
    extract(hour from order_time)::int as hour_id,
    case
        when extract(hour from order_time) < 6 then 1
        when extract(hour from order_time) < 12 then 2
        when extract(hour from order_time) < 18 then 3
        else 4
    end as part_of_day_id
from (
    select distinct order_time
    from {{ ref('stg_orders') }}
) t
