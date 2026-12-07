select distinct
    extract(quarter from order_day)::int as quarter_id,
    extract(quarter from order_day)::int as quarter_number,
    'Q' || extract(quarter from order_day)::int as quarter_label
from {{ ref('stg_orders') }}
