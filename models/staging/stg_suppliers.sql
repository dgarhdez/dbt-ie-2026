with source_data as (
    select *
    from {{ source('raw', 'suppliers') }}
),

renamed as (
    select
        supplier_id,
        supplier_name,
        contact_email,
        contact_phone,
        country,
        city,
        rating,
        lead_time_days,
        is_active,
        cast(contract_start_date as date) as contract_started_on
    from source_data
)

select *
from renamed
