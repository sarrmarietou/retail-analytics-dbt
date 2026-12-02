
with source as (

    select *
    from {{ ref('products') }}

),

cleaned as (

    select
        product_id,
        trim(product_name) as product_name,
        trim(category) as category,
        cast(unit_price as decimal(10, 2)) as unit_price,
        cast(unit_cost as decimal(10, 2)) as unit_cost

    from source

)

select *
from cleaned
