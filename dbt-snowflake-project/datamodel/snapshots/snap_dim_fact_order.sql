{% snapshot snap_dim_fact_order %}
{{
    config(
      target_database='MYDB',
      target_schema='MYDB_SH',
      unique_key='order_id',
      strategy='check',
      check_cols=['order_status_key', 'quantity', 'unit_price', 'discount_pct', 'shipping_fee', 'tax_rate', 'is_gift']
    )
}}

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
from {{ source('source', 'dim_fact_order') }}

{% endsnapshot %}