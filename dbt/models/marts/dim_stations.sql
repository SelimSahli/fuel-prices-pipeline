-- Une ligne par station, avec ses informations les plus récentes.
with latest as (
    select *
    from {{ ref('stg_fuel_prices') }}
    qualify row_number() over (
        partition by station_id
        order by extracted_at desc
    ) = 1
)

select
    station_id,
    address,
    postal_code,
    city,
    department_code,
    department_name,
    region_code,
    region_name,
    road_type,
    latitude,
    longitude,
    extracted_at as last_seen_at
from latest