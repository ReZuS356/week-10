with suppliers as (
    select
        supplier_id,
        supplier_name,
        contact_name,
        phone,
        coalesce(nullif(address, ''), 'unknown') as address,
        coalesce(nullif(city, ''), 'unknown') as city_name,
        coalesce(postal_code, 'unknown') as postal_code,
        coalesce(nullif(country, ''), 'unknown') as country_name
    from {{ ref('stg_suppliers') }}
)
select
    s.supplier_id,
    s.supplier_name,
    s.contact_name,
    s.phone,
    a.address_id
from suppliers s
join {{ ref('dim_address') }} a on a.address = s.address
join {{ ref('dim_city') }} ci
    on ci.city_id = a.city_id
    and ci.city_name = s.city_name
    and ci.postal_code = s.postal_code
join {{ ref('dim_country') }} k
    on k.country_id = ci.country_id
    and k.country_name = s.country_name
