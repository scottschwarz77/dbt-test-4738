SELECT
    ROW_NUMBER() OVER (ORDER BY store_id) AS store_key,
    store_id,
    store_name,
    city,
    state,
    country,
    store_type,
    CASE
        WHEN store_type = 'ecommerce'        THEN 'Online'
        WHEN state IN ('NY','MA','PA','CT')   THEN 'Northeast'
        WHEN state IN ('GA','FL','TX','NC')   THEN 'Southeast'
        WHEN state IN ('IL','OH','MI','IN')   THEN 'Midwest'
        ELSE                                      'West'
    END AS region
FROM {{ ref('silver_stores') }}
