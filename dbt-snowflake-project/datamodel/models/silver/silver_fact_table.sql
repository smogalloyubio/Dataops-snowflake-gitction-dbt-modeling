with source_orders as (
    select
        order_id,
        customer_key,
        product_key,
        location_key,
        payment_key,
        order_status_key,
        order_date,
        quantity,
        unit_price,
        discount_pct,
        shipping_fee,
        tax_rate,
        is_gift
    from {{ ref('bronze_dim_fact_order') }}
),

customers as (
    select
        customer_key,
        customer_name
    from {{ ref('bronze_dim_customer') }}
),

products as (
    select
        *
    from {{ ref('bronze_dim_product') }}
)

select
    f.order_id,
    f.customer_key,
    f.product_key,
    f.location_key,
    f.quantity,
    f.unit_price,
    f.discount_pct,
    f.shipping_fee,
    {{ multiply_numbers('quantity', 'unit_price', 2) }} as Total_revenue,
    f.tax_rate,
    c.customer_name,
    p.product_name,
    p.product_category

from source_orders as f
join customers as c
    on f.customer_key = c.customer_key
join products as p
    on f.product_key = p.product_key