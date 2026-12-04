with orders as (
    select
        order_id,
        customer_key,
        customer_name,
        quantity,
        total_revenue
    from {{ ref('silver_fact_table') }}
)

select
    customer_key,
    customer_name,
    count(distinct order_id) as total_orders,
    sum(coalesce(quantity, 0)) as total_units_bought,
    round(sum(coalesce(total_revenue, 0)), 2) as total_spent,
    dense_rank() over (
        order by sum(coalesce(total_revenue, 0)) desc
    ) as spend_rank
from orders
group by
    customer_key,
    customer_name
order by
    total_spent desc