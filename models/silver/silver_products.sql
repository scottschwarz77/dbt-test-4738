WITH deduped AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY product_id ORDER BY _load_timestamp DESC) AS rn
    FROM {{ ref('bronze_products') }}
    WHERE product_id IS NOT NULL
      AND cost_price ~ '^[0-9]+\.?[0-9]*$'
      AND list_price ~ '^[0-9]+\.?[0-9]*$'
)
SELECT
    product_id,
    product_name,
    category,
    subcategory,
    brand,
    CAST(cost_price AS DECIMAL(10,2))                      AS cost_price,
    CAST(list_price AS DECIMAL(10,2))                      AS list_price,
    ROUND(
        (CAST(list_price AS DECIMAL(10,2)) - CAST(cost_price AS DECIMAL(10,2)))
        / NULLIF(CAST(list_price AS DECIMAL(10,2)), 0),
        4
    )                                                      AS margin_pct,
    current_timestamp                                      AS _silver_ts
FROM deduped
WHERE rn = 1
