with sales as (

    select *
    from {{ ref('mart_sales') }}
    where order_status = 'Livrée'

)

select

    count(distinct order_id) as total_orders,

    sum(total_amount) as total_revenue,

    sum(total_cost) as total_cost,

    sum(profit) as total_profit,

    sum(quantity) as total_quantity_sold,

    round(
        sum(total_amount) / count(distinct order_id),
        2
    ) as average_order_value

from sales