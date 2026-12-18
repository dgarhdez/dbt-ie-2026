with source_data as (
    select *
    from {{ source('raw', 'returns') }}
),

renamed as (
    select
        return_id,
        order_id,
        order_item_id,
        product_id,
        customer_id,
        cast(return_date as date) as returned_on,
        return_reason,
        return_quantity,
        refund_amount,
        return_status,
        processing_fee
    from source_data
)

select *
from renamed
