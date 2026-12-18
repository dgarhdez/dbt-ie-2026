with source_data as (
    select *
    from {{ source('raw', 'categories') }}
),

renamed as (
    select
        category_id,
        category_name,
        parent_category_id,
        description,
        is_active
    from source_data
)

select *
from renamed
