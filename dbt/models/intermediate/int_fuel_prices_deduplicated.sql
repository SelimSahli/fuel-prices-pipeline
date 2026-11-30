{% set fuels = ['gazole', 'sp95', 'sp98', 'e10', 'e85', 'gplc'] %}

with prices_long as (

    {% for fuel in fuels %}
    select
        station_id,
        '{{ fuel }}'                as fuel_type,
        {{ fuel }}_price            as price,
        {{ fuel }}_updated_at       as price_updated_at,
        extracted_at
    from {{ ref('stg_fuel_prices') }}
    where {{ fuel }}_price is not null
    {% if not loop.last %}union all{% endif %}
    {% endfor %}

),

deduplicated as (
    select
        station_id,
        fuel_type,
        price,
        price_updated_at,
        min(extracted_at) as first_seen_at
    from prices_long
    group by station_id, fuel_type, price, price_updated_at
)

select * from deduplicated