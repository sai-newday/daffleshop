-- Union lineage model for Colibri cross-model traceability
with from_order_details as (
    select
        order_id,
        customer_id,
        order_date,
        status,
        amount,
        cast(null as varchar) as order_size,
        cast(null as varchar) as fulfillment_category,
        cast(null as bigint) as order_count,
        cast(null as double) as total_revenue,
        'jaffle_order_details' as record_source
    from {{ ref('jaffle_order_details') }}
),
from_order_enrichment as (
    select
        order_id,
        customer_id,
        order_date,
        status,
        amount,
        order_size,
        fulfillment_category,
        cast(null as bigint) as order_count,
        cast(null as double) as total_revenue,
        'local_order_enrichment' as record_source
    from {{ ref('local_order_enrichment') }}
),
from_revenue_summary as (
    select
        cast(null as varchar) as order_id,
        cast(null as varchar) as customer_id,
        cast(null as date) as order_date,
        cast(null as varchar) as status,
        cast(null as double) as amount,
        order_size,
        fulfillment_category,
        order_count,
        total_revenue,
        'local_revenue_summary' as record_source
    from {{ ref('local_revenue_summary') }}
)

select * from from_order_details
union all
select * from from_order_enrichment
union all
select * from from_revenue_summary
