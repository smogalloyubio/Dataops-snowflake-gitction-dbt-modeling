select 
* 
from {{ source('source', 'dim_fact_order') }}