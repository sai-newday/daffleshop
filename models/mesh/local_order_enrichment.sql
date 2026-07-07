-- Enrich orders with size and recency categories
select
    order_id,
    customer_id,
    order_date,
    status,
    amount,
    case
        when amount >= 30 then 'large'
        when amount >= 15 then 'medium'
        else 'small'
    end as order_size,
    case
        when status = 'return_pending' or status = 'returned' then 'returned'
        when status = 'shipped' or status = 'completed' then 'fulfilled'
        else 'in_progress'
    end as fulfillment_category
from {{ ref('jaffle_order_details') }}
