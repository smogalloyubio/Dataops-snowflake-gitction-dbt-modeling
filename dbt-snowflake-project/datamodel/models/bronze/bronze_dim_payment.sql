select 
* 
from {{ source('source', 'dim_payment') }}