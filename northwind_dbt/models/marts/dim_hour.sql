select distinct
    extract(hour from order_time)::int as hour_id,
    extract(hour from order_time)::int as hour,
    case when extract(hour from order_time) < 12 then 'AM' else 'PM' end as am_pm
from {{ ref('stg_orders') }}
