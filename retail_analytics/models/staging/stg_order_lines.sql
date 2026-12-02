
with source as (

    select *
    from {{ ref('order_lines') }}

),

cleaned as (

    select
        order_line_id,
        order_id,
        product_id,
        cast(quantity as integer) as quantity,
        cast(unit_price as decimal(10, 2)) as unit_price,
        cast(total_amount as decimal(10, 2)) as total_amount

    from source

)

select *
from cleaned

