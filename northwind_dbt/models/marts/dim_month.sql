select distinct
    extract(month from order_day)::int as month_id,
    extract(month from order_day)::int as month_number,
    to_char(order_day, 'FMMonth') as month_name
from {{ ref('stg_orders') }}
