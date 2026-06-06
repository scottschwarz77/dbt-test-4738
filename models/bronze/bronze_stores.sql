SELECT
    current_timestamp       AS _load_timestamp,
    'seeds/stores.csv'      AS _source_file,
    store_id,
    store_name,
    city,
    state,
    country,
    store_type
FROM {{ ref('stores') }}
