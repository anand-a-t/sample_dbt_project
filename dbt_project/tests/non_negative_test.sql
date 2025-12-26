select  
    *
from
    {{ ref('bronze_sales') }}
where
    gross_amount < 0 or net_amount < 0

-- treated as failure if returns any rows