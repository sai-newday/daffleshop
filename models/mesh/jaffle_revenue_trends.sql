-- Daily revenue trends from jaffleshop public model
select
    order_date,
    orders_count,
    customers_count,
    gross_revenue,
    avg_order_value
from {{ source('jaffleshop', 'public_daily_revenue') }}
