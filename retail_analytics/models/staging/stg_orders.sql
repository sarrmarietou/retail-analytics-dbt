
with source as (

    select *
    from {{ ref('orders') }}

),

cleaned as (

    select
        order_id,
        customer_id,
        cast(order_date as date) as order_date,
        trim(order_status) as order_status,
        trim(payment_method) as payment_method

    from source

)

select *
from cleaned
