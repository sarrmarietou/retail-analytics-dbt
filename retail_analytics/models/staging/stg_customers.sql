
with source as (

    select *
    from {{ ref('customers') }}

),

cleaned as (

    select
        customer_id,
        trim(customer_name) as customer_name,
        trim(city) as city,
        upper(country) as country,
        customer_segment,
        cast(registration_date as date) as registration_date

    from source

)

select *
from cleaned
