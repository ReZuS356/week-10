with cities as (
    select
        city,
        postal_code,
        coalesce(nullif(country, ''), 'unknown') as country_name
    from {{ ref('stg_customers') }}
    union
    select
        city,
        postal_code,
        coalesce(nullif(country, ''), 'unknown')
    from {{ ref('stg_suppliers') }}
),
cleaned as (
    select distinct
        coalesce(nullif(city, ''), 'unknown') as city_name,
        coalesce(postal_code, 'unknown') as postal_code,
        country_name
    from cities
)
select
    row_number() over (order by c.country_name, c.city_name, c.postal_code)::int as city_id,
    c.city_name,
    c.postal_code,
    k.country_id
from cleaned c
join {{ ref('dim_country') }} k on k.country_name = c.country_name
