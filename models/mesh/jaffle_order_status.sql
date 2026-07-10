-- Order status summary from jaffleshop public model (with blast radius test)
select
    status,
    orders_count
from {{ source('jaffleshop', 'public_order_status_summary') }}
