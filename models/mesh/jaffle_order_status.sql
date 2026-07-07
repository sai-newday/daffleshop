-- Order status summary from jaffleshop public model
select
    status,
    orders_count,
    customers_count,
    total_amount,
    avg_order_value
from {{ source('jaffleshop', 'public_order_status_summary') }}
