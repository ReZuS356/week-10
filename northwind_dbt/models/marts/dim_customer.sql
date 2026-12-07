with customers as (
    select
        customer_id,
        customer_name,
        contact_name,
        coalesce(nullif(address, ''), 'unknown') as address,
        coalesce(nullif(city, ''), 'unknown') as city_name,
        coalesce(postal_code, 'unknown') as postal_code,
        coalesce(nullif(country, ''), 'unknown') as country_name
    from {{ ref('stg_customers') }}
)
select
    cu.customer_id,
    cu.customer_name,
    cu.contact_name,
    a.address_id
from customers cu
join {{ ref('dim_address') }} a on a.address = cu.address
join {{ ref('dim_city') }} ci
    on ci.city_id = a.city_id
    and ci.city_name = cu.city_name
    and ci.postal_code = cu.postal_code
join {{ ref('dim_country') }} k
    on k.country_id = ci.country_id
    and k.country_name = cu.country_name
