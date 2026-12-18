with source_data as (
    select *
    from {{ source('raw', 'website_sessions') }}
),

renamed as (
    select
        session_id,
        customer_id,
        cast(session_date as date) as session_on,
        device_type,
        browser,
        source as source_channel,
        landing_page,
        page_views,
        session_duration_seconds,
        is_bounce,
        converted,
        ip_address
    from source_data
)

select *
from renamed
