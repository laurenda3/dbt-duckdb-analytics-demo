with source_data as (
    select * from {{ ref('raw_customers') }}
)

select
    customer_id,
    upper(first_name) as first_name_clean,
    upper(last_name) as last_name_clean,
    email
from source_data