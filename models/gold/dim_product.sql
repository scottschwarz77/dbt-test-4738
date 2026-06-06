SELECT
    ROW_NUMBER() OVER (ORDER BY product_id) AS product_key,
    product_id,
    product_name,
    category,
    subcategory,
    brand,
    cost_price,
    list_price,
    CASE
        WHEN list_price < 25 THEN 'Budget'
        WHEN list_price < 75 THEN 'Mid'
        ELSE                     'Premium'
    END AS price_band,
    margin_pct
FROM {{ ref('silver_products') }}
