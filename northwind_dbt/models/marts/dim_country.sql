with countries as (
    select coalesce(nullif(country, ''), 'unknown') as country_name
    from {{ ref('stg_customers') }}
    union
    select coalesce(nullif(country, ''), 'unknown')
    from {{ ref('stg_suppliers') }}
)
select
    row_number() over (order by country_name)::int as country_id,
    country_name
from countries
