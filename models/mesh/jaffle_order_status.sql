-- Order status summary from jaffleshop public model (with blast radius test)
select
    status,
    orders_count,
    customers_count,
    total_amount,
    avg_order_value,
    orders_count * avg_order_value as total_by_calculation
from {{ source('jaffleshop', 'public_order_status_summary') }}
