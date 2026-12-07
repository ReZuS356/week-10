select
    supplier_id,
    trim(supplier_name) as supplier_name,
    trim(contact_name) as contact_name,
    trim(address) as address,
    trim(city) as city,
    nullif(trim(postal_code), '') as postal_code,
    trim(country) as country,
    trim(phone) as phone
from {{ source('bronze', 'suppliers') }}
