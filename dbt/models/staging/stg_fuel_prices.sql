with source as (
    select * from {{ source('raw', 'fuel_prices') }}
),

renamed as (
    select
        -- Station
        id                                      as station_id,
        try_cast(latitude as double) / 100000   as latitude,
        try_cast(longitude as double) / 100000  as longitude,
        adresse                                 as address,
        cp                                      as postal_code,
        ville                                   as city,
        pop                                     as road_type,
        code_departement                        as department_code,
        departement                             as department_name,
        code_region                             as region_code,
        region                                  as region_name,

        -- Prix et dates de mise à jour par carburant
        try_cast(gazole_prix as double)         as gazole_price,
        try_cast(gazole_maj as timestamptz)     as gazole_updated_at,
        try_cast(sp95_prix as double)           as sp95_price,
        try_cast(sp95_maj as timestamptz)       as sp95_updated_at,
        try_cast(sp98_prix as double)           as sp98_price,
        try_cast(sp98_maj as timestamptz)       as sp98_updated_at,
        try_cast(e10_prix as double)            as e10_price,
        try_cast(e10_maj as timestamptz)        as e10_updated_at,
        try_cast(e85_prix as double)            as e85_price,
        try_cast(e85_maj as timestamptz)        as e85_updated_at,
        try_cast(gplc_prix as double)           as gplc_price,
        try_cast(gplc_maj as timestamptz)       as gplc_updated_at,

        -- Métadonnées de chargement
        _source_file                            as source_file,
        strptime(
            regexp_extract(_source_file, '(\d{8}T\d{6})Z', 1),
            '%Y%m%dT%H%M%S'
        )                                       as extracted_at

    from source
)

select * from renamed