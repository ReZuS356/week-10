select distinct
    extract(isodow from order_day)::int as day_id,
    extract(isodow from order_day)::int as day_number,
    to_char(order_day, 'FMDay') as day_name
from {{ ref('stg_orders') }}
