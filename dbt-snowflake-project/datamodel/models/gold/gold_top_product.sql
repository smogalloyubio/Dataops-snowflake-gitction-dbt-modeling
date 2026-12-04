with orders as (
    select
        order_id,
        product_key,
        product_name,
        product_category,
        quantity,
        total_revenue
    from {{ ref('silver_fact_table') }}
)

select
    product_key,
    product_name,
    product_category,
    count(distinct order_id) as total_orders,
    sum(coalesce(quantity, 0)) as total_units_sold,
    round(sum(coalesce(total_revenue, 0)), 2) as product_revenue
from orders
group by
    product_key,
    product_name,
    product_category
order by
    product_revenue desc