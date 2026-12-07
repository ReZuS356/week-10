select
    order_id,
    customer_id,
    employee_id,
    order_date,
    order_date::date as order_day,
    order_date::time as order_time,
    shipper_id
from {{ source('bronze', 'orders') }}
