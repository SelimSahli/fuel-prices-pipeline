-- Signale les prix hors d'une fourchette réaliste pour chaque carburant.
{{ config(severity='warn') }}

select
    station_id,
    fuel_type,
    price,
    price_updated_at
from {{ ref('int_fuel_prices_deduplicated') }}
where {{ is_price_outlier('fuel_type', 'price') }}