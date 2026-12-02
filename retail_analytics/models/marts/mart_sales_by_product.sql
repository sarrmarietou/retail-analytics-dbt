with sales as (
    select *
    from {{ ref('mart_sales') }}
    where order_status = 'Livrée'
      and product_id is not null
)

select
    product_id,
    product_name,
    category,
    sum(quantity) as total_quantity_sold,
    count(distinct order_id) as total_orders,
    sum(total_amount) as total_revenue,
    sum(total_cost) as total_cost,
    sum(profit) as total_profit,
    round(
        100.0 * sum(profit) / nullif(sum(total_amount), 0),
        2
    ) as profit_margin_percentage

from sales
group by
    product_id,
    product_name,
    category
order by total_revenue desc