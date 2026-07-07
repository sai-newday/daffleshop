-- Aggregate revenue by order size and category
select
    order_size,
    fulfillment_category,
    count(*) as order_count,
    sum(amount) as total_revenue,
    avg(amount) as avg_order_value,
    count(distinct customer_id) as distinct_customers
from {{ ref('local_order_enrichment') }}
group by 1, 2
