with source_data as (
    select *
    from {{ source('raw', 'inventory') }}
),

renamed as (
    select
        product_id,
        warehouse,
        current_stock,
        reorder_point,
        max_stock,
        cast(last_updated as timestamp) as last_updated_at,
        supplier_id
    from source_data
)

select *
from renamed
