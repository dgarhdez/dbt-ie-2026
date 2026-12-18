with source_data as (
    select *
    from {{ source('raw', 'customers') }}
),

renamed as (
    select
        customer_id,
        first_name,
        last_name,
        email,
        phone,
        age,
        gender,
        country,
        state,
        city,
        cast(registration_date as date) as registered_on,
        customer_segment,
        is_active
    from source_data
)

select *
from renamed
