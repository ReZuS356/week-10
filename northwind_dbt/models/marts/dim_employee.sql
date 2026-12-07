select
    employee_id,
    first_name,
    last_name,
    birth_date
from {{ ref('stg_employees') }}
