with addresses as (
    select
        address,
        city,
        postal_code,
        coalesce(nullif(country, ''), 'unknown') as country_name
    from {{ ref('stg_customers') }}
    union
    select
        address,
        city,
        postal_code,
        coalesce(nullif(country, ''), 'unknown')
    from {{ ref('stg_suppliers') }}
),
cleaned as (
    select distinct
        coalesce(nullif(address, ''), 'unknown') as address,
        coalesce(nullif(city, ''), 'unknown') as city_name,
        coalesce(postal_code, 'unknown') as postal_code,
        country_name
    from addresses
)
select
    row_number() over (order by c.country_name, c.city_name, c.address)::int as address_id,
    c.address,
    ci.city_id
from cleaned c
join {{ ref('dim_city') }} ci
    on ci.city_name = c.city_name
    and ci.postal_code = c.postal_code
join {{ ref('dim_country') }} k
    on k.country_id = ci.country_id
    and k.country_name = c.country_name
