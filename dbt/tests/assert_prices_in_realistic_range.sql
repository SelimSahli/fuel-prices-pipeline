-- Signale les prix hors d'une fourchette réaliste pour chaque carburant.
{{ config(severity='warn') }}

select
    station_id,
    fuel_type,
    price,
    price_updated_at
from {{ ref('int_fuel_prices_deduplicated') }}
where
    (fuel_type in ('e85', 'gplc') and (price < 0.5 or price > 1.8))
    or (fuel_type not in ('e85', 'gplc') and (price < 1.0 or price > 3.5))