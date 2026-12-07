select
    employee_id,
    trim(first_name) as first_name,
    trim(last_name) as last_name,
    birth_date,
    trim(notes) as notes
from {{ source('bronze', 'employees') }}
