with source_data as (
    select *
    from {{ source('raw', 'marketing_campaigns') }}
),

renamed as (
    select
        campaign_id,
        campaign_name,
        campaign_type,
        channel,
        cast(start_date as date) as starts_on,
        cast(end_date as date) as ends_on,
        budget,
        target_audience,
        expected_impressions,
        actual_impressions,
        clicks,
        conversions,
        status
    from source_data
)

select *
from renamed
