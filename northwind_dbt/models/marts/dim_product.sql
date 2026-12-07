select
    product_id,
    product_name,
    unit,
    price,
    category_id,
    supplier_id
from {{ ref('stg_products') }}
