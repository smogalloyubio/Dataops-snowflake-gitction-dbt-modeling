with orders as (
    select
        order_id,
        location_key,
        quantity,
        total_revenue
    from {{ ref('silver_fact_table') }}
),

locations as (
    select
        location_key,
        country
    from {{ ref('bronze_dim_location') }}
)

select
    coalesce(l.country, 'Unknown') as country,
    count(distinct o.order_id) as total_orders,
    sum(coalesce(o.quantity, 0)) as total_units_sold,
    round(sum(coalesce(o.total_revenue, 0)), 2) as total_sales
from orders as o
left join locations as l
    on o.location_key = l.location_key
group by
    coalesce(l.country, 'Unknown')
order by
    total_sales desc