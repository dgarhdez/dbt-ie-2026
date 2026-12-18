with source_data as (
    select *
    from {{ source('raw', 'shipping') }}
),

renamed as (
    select
        order_id,
        carrier,
        tracking_number,
        shipping_method,
        shipping_cost,
        cast(ship_date as timestamp) as shipped_at,
        cast(estimated_delivery as timestamp) as estimated_delivery_at,
        cast(actual_delivery as timestamp) as delivered_at,
        shipping_status,
        weight_kg
    from source_data
)

select *
from renamed
