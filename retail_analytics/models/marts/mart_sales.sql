with order_details as (

    select *
    from {{ ref('int_order_details') }}

),

customers as (

    select *
    from {{ ref('stg_customers') }}

),

products as (

    select *
    from {{ ref('stg_products') }}

),

sales as (

    select
        od.order_id,
        od.order_line_id,
        od.order_date,
        od.order_status,

        c.customer_id,
        c.customer_name,
        c.city,
        c.country,
        c.customer_segment,

        p.product_id,
        p.product_name,
        p.category,

        od.quantity,
        od.unit_price,
        od.total_amount,

        od.quantity * p.unit_cost as total_cost,

        od.total_amount - (od.quantity * p.unit_cost) as profit

    from order_details od

    left join customers c
        on od.customer_id = c.customer_id

    left join products p
        on od.product_id = p.product_id

)

select
    *,
    sum(total_amount) over (
        partition by order_id
    ) as order_revenue,

    sum(total_cost) over (
        partition by order_id
    ) as order_cost,

    sum(profit) over (
        partition by order_id
    ) as order_profit

from sales