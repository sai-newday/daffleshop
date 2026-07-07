-- Raw order data from jaffleshop public model
select
    order_id,
    customer_id,
    order_date,
    status,
    amount
from {{ source('jaffleshop', 'public_orders') }}
