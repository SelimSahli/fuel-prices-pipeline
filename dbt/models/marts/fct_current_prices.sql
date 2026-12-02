-- Prix le plus récent de chaque carburant dans chaque station.
with latest_prices as (
    select *
    from {{ ref('int_fuel_prices_deduplicated') }}
    qualify row_number() over (
        partition by station_id, fuel_type
        order by price_updated_at desc
    ) = 1
),

last_extraction as (
    select max(extracted_at) as extracted_at
    from {{ ref('stg_fuel_prices') }}
)

select
    p.station_id,
    p.fuel_type,
    p.price,
    p.price_updated_at,
    date_diff('day', timezone('UTC', p.price_updated_at), l.extracted_at) as price_age_days,
    date_diff('day', timezone('UTC', p.price_updated_at), l.extracted_at) > 7 as is_stale,
    {{ is_price_outlier('p.fuel_type', 'p.price') }} as is_outlier
from latest_prices as p
cross join last_extraction as l