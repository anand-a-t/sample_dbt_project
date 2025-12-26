{% test generic_non_negative(model, column_name) %}

with validation as (

    select
        {{ column_name }} as non_negative_field

    from {{ model }}
    where {{ column_name }} < 0

),

validation_errors as (

    select
        *

    from validation
    -- if this is true, then even_field is actually odd!
    where non_negative_field < 0

)

select *
from validation_errors

{% endtest %}