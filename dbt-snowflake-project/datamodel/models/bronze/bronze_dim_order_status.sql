select 
* 
from {{ source('source', 'dim_order_status') }}