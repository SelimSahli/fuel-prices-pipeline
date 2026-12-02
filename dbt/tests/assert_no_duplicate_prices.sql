-- Chaque combinaison station / carburant / prix / date de mise à jour doit être unique.
select
    station_id,
    fuel_type,
    price,
    price_updated_at,
    count(*) as occurrences
from {{ ref('int_fuel_prices_deduplicated') }}
group by station_id, fuel_type, price, price_updated_at
having count(*) > 1