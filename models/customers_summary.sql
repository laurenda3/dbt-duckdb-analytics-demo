with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('raw_orders') }}
)

select
    c.customer_id,
    c.first_name_clean,
    c.last_name_clean,
    count(o.order_id) as total_orders,
    coalesce(sum(o.amount), 0) as total_spend
from customers c
left join orders o on c.customer_id = o.customer_id
group by 1, 2, 3