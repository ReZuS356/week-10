select
    order_detail_id,
    order_id,
    product_id,
    quantity
from {{ source('bronze', 'orderdetails') }}
