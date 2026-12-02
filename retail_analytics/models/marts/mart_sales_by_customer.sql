with sales as (
    select *
    from {{ ref('mart_sales') }}
    where order_status = 'Livrée'
      and product_id is not null
),

customer_sales as (
    select
        customer_id,
        customer_name,
        city,
        country,
        customer_segment,
        count(distinct order_id) as total_orders,
        sum(quantity) as total_quantity_sold,
        sum(total_amount) as total_revenue,
        sum(total_cost) as total_cost,
        sum(profit) as total_profit,
        round(
            sum(total_amount) / nullif(count(distinct order_id), 0),
            2
        ) as average_order_value
    from sales
    group by
        customer_id,
        customer_name,
        city,
        country,
        customer_segment
)

select
    *,
    round(
        100.0 * total_profit / nullif(total_revenue, 0),
        2
    ) as profit_margin_percentage
from customer_sales
order by total_revenue desc