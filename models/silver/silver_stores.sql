WITH deduped AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY store_id ORDER BY _load_timestamp DESC) AS rn
    FROM {{ ref('bronze_stores') }}
    WHERE store_id IS NOT NULL
)
SELECT
    store_id,
    store_name,
    NULLIF(city,  'N/A') AS city,
    NULLIF(state, 'N/A') AS state,
    country,
    store_type,
    current_timestamp    AS _silver_ts
FROM deduped
WHERE rn = 1
