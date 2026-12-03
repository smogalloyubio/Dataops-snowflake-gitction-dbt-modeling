select
    order_id,
    quantity,
    unit_price,
    {{ multiply_numbers('quantity', 'unit_price', 2) }} as Total_revenue
from {{ ref('bronze_dim_fact_order') }}