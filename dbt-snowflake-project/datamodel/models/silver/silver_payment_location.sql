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

location as (
    select
        *
    from {{ ref('bronze_dim_location') }}
),

payment as (
    select
        *
    from {{ ref('bronze_dim_payment') }}
)

select
    f.order_id,
    p.payment_key,
    l.location_key,
    p.payment_method,
    l.country,
    l.city,
    f.quantity,
    f.unit_price,
    f.discount_pct,
    f.shipping_fee,
    {{ multiply_numbers('quantity', 'unit_price', 2) }} as Total_revenue,
    f.tax_rate


from source_orders as f
join location as l
    on f.location_key = l.location_key
join payment as p
    on f.payment_key = p.payment_key