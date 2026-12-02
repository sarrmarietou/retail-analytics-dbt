
with orders as (

    select *
    from {{ ref('stg_orders') }}

),

order_lines as (

    select *
    from {{ ref('stg_order_lines') }}

),

order_details as (

    select
        o.order_id,
        o.customer_id,
        o.order_date,
        o.order_status,
        o.payment_method,
        ol.order_line_id,
        ol.product_id,
        ol.quantity,
        ol.unit_price,
        ol.total_amount

    from orders o
    left join order_lines ol
        on o.order_id = ol.order_id

)

select *
from order_details
