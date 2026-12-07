select
    shipper_id,
    shipper_name,
    phone
from {{ ref('stg_shippers') }}
